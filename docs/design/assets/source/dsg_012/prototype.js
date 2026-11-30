"use strict";

const stations = [
  ["S01", "온빛역", "G01", "D01", 0, 0], ["S02", "솔마루역", "G01", "D02", 1, 0],
  ["S03", "해오름역", "G02", "D03", 2, 0], ["S04", "별하역", "G02", "D04", 3, 0],
  ["S05", "다온역", "G03", "D05", 0, 1], ["S06", "새봄역", "G03", "D06", 1, 1],
  ["S07", "여울역", "G04", "D07", 2, 1], ["S08", "푸른뜰역", "G04", "D08", 3, 1],
  ["S09", "다온마루역", "G03", "D05", 0, 2], ["S10", "새봄마루역", "G03", "D06", 1, 2],
  ["S11", "여울누리역", "G04", "D07", 2, 2], ["S12", "푸른뜰어울림역", "G04", "D08", 3, 2],
].map(([id, name, district, ward, x, y]) => ({ id, name, district, ward, x, y }));
const stationById = new Map(stations.map(station => [station.id, station]));
const links = [
  ["S01", "S02"], ["S01", "S05"], ["S02", "S03"], ["S02", "S06"], ["S03", "S04"],
  ["S03", "S07"], ["S04", "S08"], ["S05", "S06"], ["S05", "S09"], ["S06", "S07"],
  ["S06", "S10"], ["S07", "S08"], ["S07", "S11"], ["S08", "S12"], ["S09", "S10"],
  ["S10", "S11"], ["S11", "S12"],
];
const initialRoute = ["S01", "S02", "S03", "S04", "S08", "S07"];
const operatingRoute = ["S01", "S02", "S03", "S04", "S08", "S12"];
const scenes = {
  planning: { day: 1, minute: 411, time: "06:51", cash: 1000000, available: 1000000 },
  operations: { day: 5, minute: 5844, time: "01:24", cash: 1271900, available: 1071900 },
};
const concepts = {
  atlas: {
    name: "노선 설계판", background: "#e9eee2", route: "#0a6650",
    connection: "#677c6c", labels: "#476458", grid: "#d8e1d1",
    description: "행정 구획과 노선 연결",
  },
  control: {
    name: "운영 관제", background: "#101a29", route: "#73e6da",
    connection: "#71849b", labels: "#91a6bd", grid: "#243449",
    description: "노선 위상과 연결 상태",
  },
  desk: {
    name: "업무 데스크", background: "#efe7e0", route: "#804894",
    connection: "#8d708e", labels: "#6f5268", grid: "#d8c9cc",
    description: "구역과 사업 상태",
  },
};
const popupTitles = {
  plan: ["S01 · 노선 계획", "역 정보와 계획"],
  jobs: ["P01 · 후보 조회", "사업 관리"],
  company: ["회사 현황", "회사 정보"],
  finance: ["P07 · 재무·보고", "운영 보고"],
};
const scenarios = ["normal", "locked", "empty", "error", "long"];
const taskItems = [
  ["map", "map", "지도"], ["plan", "route", "노선 계획"], ["jobs", "jobs", "사업 관리"],
  ["company", "firm", "회사 정보"], ["finance", "book", "재무·보고"],
];
const query = new URLSearchParams(location.search);
const chosenConcept = query.get("concept");
const initialPopup = query.get("screen");
const initialScenario = query.get("state");
if (query.get("capture") === "game") document.body.classList.add("game-capture");
const state = {
  concept: Object.hasOwn(concepts, chosenConcept) ? chosenConcept : "atlas",
  popup: initialPopup === "map" ? null : Object.hasOwn(popupTitles, initialPopup) ? initialPopup : "plan",
  scenario: scenarios.includes(initialScenario) ? initialScenario : "normal", scene: initialPopup === "finance" ? "operations" : "planning",
  station: "S12", route: [...initialRoute], revision: 6, editing: false, notice: "",
  returnTo: null, opener: "task-plan", reportVisible: initialPopup === "finance",
};
const preview = document.querySelector("#preview");
const scenarioControl = document.querySelector("#scenario");
const live = document.querySelector("#announce");
const number = new Intl.NumberFormat("ko-KR");
const format = value => number.format(value);
const icon = name => `<span class="marker ${name}" aria-hidden="true"></span>`;
const focusKey = key => `data-focus="${key}"`;

function hud() {
  const scene = scenes[state.scene];
  return `<header class="hud">
    <div class="hud-title"><span class="emblem">${icon("route")}</span><div><strong>시철 회사</strong>
      <small>MetroManager · 도시 C01</small></div></div>
    <dl aria-label="현재 회사와 게임 상태">
      <div class="clock"><dt>게임일 ${scene.day}</dt><dd>${scene.time} · ${state.scene === "planning" ? "정지" : "비교 고정"}</dd></div>
      <div><dt>총현금</dt><dd>${format(scene.cash)}</dd></div>
      <div><dt>신규약정 가용금</dt><dd>${format(scene.available)}</dd></div>
    </dl>
  </header>`;
}

function showingOperations() {
  return state.scene === "operations" && state.popup !== "plan";
}

function visibleRoute() {
  return showingOperations() ? operatingRoute : state.route;
}

function mapMarkup() {
  const view = concepts[state.concept];
  const route = visibleRoute();
  const routeLabel = showingOperations() ? "P-A 운영 노선" : "계획 노선";
  const nodes = stations.map(station => {
    const order = route.indexOf(station.id) + 1;
    const selected = state.station === station.id;
    const label = `${station.name} · ${station.id} · ${station.ward}${order ? ` · ${routeLabel} 순서 ${order}` : ""}`;
    return `<button type="button" class="map-node" data-station="${station.id}" data-in-route="${Boolean(order)}"
      data-map-node="${station.id}" ${focusKey(`map-${station.id}`)} aria-pressed="${selected}" aria-label="${label}">
      <span class="node-dot" aria-hidden="true">${order || station.id.slice(1)}</span>
      <span class="station-label">${station.name}</span></button>`;
  }).join("");
  return `<div class="map-stage" aria-label="C01 노선 지도">
    <canvas id="map-art" aria-hidden="true"></canvas>
    <div class="map-label"><strong>C01 도시 지도</strong><small>${view.description} · 후보역 12개</small></div>
    <div class="map-stations" role="group" aria-label="지도에서 역 정보 읽기">${nodes}</div>
    <div class="map-key" aria-hidden="true"><span><i></i>${routeLabel}</span><span><i class="candidate-key"></i>연결 후보</span><span><i class="selected-key"></i>선택 역</span></div>
  </div>`;
}

function taskbar() {
  return `<nav class="taskbar" aria-label="작업 상태줄">${taskItems.map(([id, symbol, label]) => {
    const open = id === state.popup || (id === "map" && !state.popup);
    return `<button type="button" data-task="${id}" ${focusKey(`task-${id}`)} ${id === "map"
      ? `aria-pressed="${open}"` : `aria-expanded="${open}"${open ? ' aria-controls="game-popup"' : ""}`}>
      ${icon(symbol)}<span class="task-text">${label}</span></button>`;
  }).join("")}</nav>`;
}

function connected(a, b) {
  return links.some(([start, end]) => (start === a && end === b) || (start === b && end === a));
}

function routeIssue(route) {
  if (route.length < 6 || route.length > 8) return "계획에는 서로 다른 역이 6~8개 필요합니다.";
  if (new Set(route).size !== route.length) return "같은 역은 한 번만 포함할 수 있습니다.";
  if (route.some((id, i) => i > 0 && !connected(route[i - 1], id))) return "연결된 후보역을 이웃 순서에 두세요.";
  return "";
}

function routeOperation(operation) {
  const route = [...state.route];
  const index = route.indexOf(state.station);
  const end = route.at(-1);
  if (operation === "add" && index === -1 && route.length < 8 && connected(end, state.station)) {
    route.push(state.station);
  } else if (operation === "remove" && index >= 0) {
    route.splice(index, 1);
  } else if (operation === "up" && index > 0) {
    [route[index - 1], route[index]] = [route[index], route[index - 1]];
  } else if (operation === "down" && index >= 0 && index < route.length - 1) {
    [route[index], route[index + 1]] = [route[index + 1], route[index]];
  } else {
    return false;
  }
  state.route = route;
  state.revision += 1;
  state.notice = `계획판 ${state.revision}에 반영했습니다.`;
  return true;
}

function action(id, label, options = {}) {
  const { primary = false, disabled = false, description } = options;
  return `<button type="button" class="action${primary ? " primary" : ""}" data-action="${id}" ${focusKey(id)}
    ${disabled ? "disabled" : ""}${description ? ` aria-describedby="${description}"` : ""}>${label}</button>`;
}

function renderPlan() {
  const station = stationById.get(state.station);
  const index = state.route.indexOf(station.id);
  const locked = state.scenario === "locked";
  const error = routeIssue(state.route);
  const noAdd = index !== -1 ? "이미 계획에 포함된 역입니다."
    : state.route.length >= 8 ? "한 계획에는 최대 8역을 넣을 수 있습니다."
    : !connected(state.route.at(-1), station.id) ? "선택한 역은 현재 종점과 바로 연결되지 않습니다." : "";
  const list = stations.map(item => `<li><button type="button" data-station="${item.id}"
    ${focusKey(`list-${item.id}`)} aria-pressed="${station.id === item.id}"><code>${item.id}</code><b>${item.name}</b></button></li>`).join("");
  const plan = state.route.map((id, i) => `<li><span>${i + 1}</span><span>${stationById.get(id).name}</span></li>`).join("");
  const editingActions = state.editing ? `<div class="edit-actions" aria-label="선택한 역의 편집 동작">
    ${action("add", "종점에 추가", { primary: true, disabled: Boolean(noAdd), description: "edit-reason" })}
    ${action("up", "앞으로", { disabled: index <= 0 })}
    ${action("down", "뒤로 순서 이동", { disabled: index < 0 || index >= state.route.length - 1 })}
    ${action("remove", "계획에서 제거", { disabled: index < 0 })}
  </div><p id="edit-reason" class="reason">${noAdd || "선택한 역을 종점 다음에 추가할 수 있습니다."}</p>` : "";
  return {
    body: `<div class="mode-line"><span class="pill">${state.editing ? "계획 편집" : "읽기 모드"}</span>
        <span class="sub">${state.editing ? "역 선택 후 아래 편집 동작을 실행" : "지도·목록에서 역을 선택"}</span></div>
      <section class="current-station"><div><h2>${station.name}</h2><p class="sub">${station.id} · ${station.district} 구 · ${station.ward} 동</p></div>
        <span class="pill">${index >= 0 ? `계획 ${index + 1}번째` : "후보역"}</span></section>
      <ul class="station-list" aria-label="후보역 12개">${list}</ul>${editingActions}
      <section class="route-section"><h2>계획 역 순서 · ${state.route.length}역 · 계획판 ${state.revision}</h2>
        <ol class="route-list" aria-label="계획 순서">${plan}</ol>
        <p class="message${locked || error ? " warning" : ""}" id="plan-reason">${locked
          ? "심사 접수 상태 예시. 계획 편집은 잠겨 있고 역 정보는 읽을 수 있습니다."
          : error || "계획 조건 충족 · 역 정보 선택은 계획에 반영되지 않습니다."}</p>
        <p class="sub">노선 예측 · 아직 계산하지 않음</p>
        ${state.notice ? `<p class="sub">${state.notice}</p>` : ""}</section>`,
    footer: `${action("edit", state.editing ? "읽기 모드" : "계획 편집", { disabled: locked, description: "plan-reason" })}
      ${action("next-plan", "다음 업무 보기", { primary: true, disabled: Boolean(error), description: "plan-reason" })}`,
  };
}

function renderJobs() {
  const from = state.returnTo?.popup;
  const isPlanning = state.scene === "planning";
  const tenders = isPlanning ? `<div class="query-item"><div><h2>B01-R1 · P-A</h2><p class="sub">C01 시청 · 마감 T1800</p></div><span class="pill">접수 중</span></div>
      <div class="query-item"><div><h2>B02-R1 · P-B</h2><p class="sub">정부 공고 · 마감 T1800</p></div><span class="pill">접수 중</span></div>`
    : `<div class="query-item"><div><h2>B01-R1 · P-A</h2><p class="sub">C01 시청 · 마감 T1800 · 86 대 80</p></div><span class="pill">낙찰</span></div>
      <div class="query-item"><div><h2>B02-R1 · P-B</h2><p class="sub">정부 공고 · 마감 T1800 · 신규 응찰 불가</p></div><span class="pill">접수 종료</span></div>`;
  return {
    body: `<p class="message">후보를 확인할 수 있습니다. 실제 응찰 자격과 계약 조건은 각 사업에서 확인합니다.</p>
      ${tenders}
      <div class="query-item"><div><h2>회사 제안</h2><p class="sub">별도 사업 후보를 확인할 수 있습니다.</p></div><span class="pill">조회</span></div>
      <p class="sub">이 장면에서 조회는 응찰·심사 요청·계약·지급 효과를 만들지 않습니다.</p>`,
    footer: from ? action("back", from === "finance" ? "재무·보고로 돌아가기" : "노선 계획으로 돌아가기", { primary: true })
      : action("close", "지도에서 계속", { primary: true }),
  };
}

const reportRows = [
  ["운영비 발생", 20600], ["운영비 즉시 지급", 20600], ["미지급 운영비 후정산", 0],
  ["운영비 지급 합계", 20600], ["도착 운임", 91900], ["정부금", 0],
  ["공사비 발생", 155417], ["공사 기성 지급", 155625],
];
const currentRows = [
  ["운영비 발생", 0], ["운영비 즉시 지급", 0], ["미지급 운영비 후정산", 0],
  ["운영비 지급 합계", 0], ["도착 운임", 600], ["정부금", 0], ["공사비 발생", 0], ["공사 기성 지급", 0],
];
const closingFunds = [["제한현금", 200000], ["자유현금", 1071300], ["예약금", 0], ["신규약정 가용금", 1071300], ["미지급금", 0]];
const operations = [["서비스 게임분", 206], ["요청 통행", 925], ["탑승 통행", 925], ["완료 통행", 919],
  ["미탑승 통행", 0], ["늦은 완료 통행", 0], ["기초 이동 중", 0], ["마감 시 이동 중", 6], ["만족도", "50점 → 55점"]];

function currentFunds() {
  const scene = scenes[state.scene];
  return [["제한현금", scene.cash - scene.available], ["자유현금", scene.available], ["예약금", 0],
    ["신규약정 가용금", scene.available], ["미지급금", 0]];
}

function ledgerRows(rows) {
  return `<dl>${rows.map(([label, value]) => `<div><dt>${label}</dt><dd>${typeof value === "number" ? format(value) : value}</dd></div>`).join("")}</dl>`;
}

function renderCompany() {
  const scene = scenes[state.scene];
  return {
    body: `<section class="ledger current"><h2>현재 자금 · 게임일 ${scene.day}, T${scene.minute}</h2>
      <div class="metric">${format(scene.cash)}</div><div class="metric-caption">총현금 · 게임 통화</div>
      ${ledgerRows(currentFunds())}<p class="sub">${state.scene === "operations" ? "사업별 제한현금 · P-A 200,000 · 예약금 0"
        : "사업별 제한현금·예약금 없음"}</p></section>${longAmount()}`,
    footer: action("company-finance", "재무·보고 열기", { primary: true }),
  };
}

function longAmount() {
  if (state.scenario !== "long") return "";
  return '<section class="ledger breakdown"><h2>TEST_ONLY · 12자리 금액 표기</h2><div class="metric">123,456,789,012</div><div class="metric-caption">표기 예시 · 게임 통화</div></section>';
}

function renderFinance() {
  const scene = scenes[state.scene];
  const error = state.scenario === "error";
  const empty = state.scenario === "empty" || state.scene !== "operations";
  const report = state.reportVisible && !error && !empty;
  const reason = error ? "보고 자료 오류 · 이번 장면에서 공고 조회를 할 수 없습니다."
    : empty ? "유효한 마감 보고 없음 · 첫 실적 보고 후 공고 조회가 가능합니다."
    : report ? "첫 실적 보고 근거로 후보를 조회할 수 있습니다."
    : "첫 실적 보고를 먼저 열어 주세요.";
  const fixed = report ? `<section class="ledger fixed"><h2>확정 과거 보고 · 마감일 4</h2>
    <div class="metric">1,271,300</div><div class="metric-caption">마감 총현금 · 게임 통화</div>${ledgerRows(reportRows)}
    <details class="breakdown"><summary>마감 자금·운영 상세</summary>${ledgerRows([...closingFunds, ...operations])}
    <p class="sub">P-A 제한현금 200,000 · 예약금 0</p><div class="report-key">P-A · r06-completion-game · run--9223371983654222431/day-4</div></details></section>`
    : `<section class="ledger"><h2>확정 과거 보고</h2><p class="message ${error ? "error" : "warning"}">${reason}</p></section>`;
  const current = `<section class="ledger current"><h2>현재 · 게임일 ${scene.day} 미마감</h2>
    <div class="metric">${format(scene.cash)}</div><div class="metric-caption">현재 총현금 · 게임 통화</div>
    ${ledgerRows(state.scene === "operations" ? currentRows : currentRows.map(([label]) => [label, 0]))}
    <details class="breakdown"><summary>현재 자금 상세</summary>${ledgerRows(currentFunds())}
    ${state.scene === "operations" ? "<p class='sub'>P-A 제한현금 200,000 · 예약금 0</p>" : ""}</details></section>`;
  return {
    body: `<div class="report-heading"><h2>${state.scene === "operations" ? "P-A · 영업 첫 마감" : "요약 · 영업 전"}</h2>
      <label class="sr-only" for="report-day">마감 보고일</label><select id="report-day" ${focusKey("report-day")} ${error || empty ? "disabled" : ""}>
      <option value="" ${report ? "" : "selected"}>보고일 선택</option><option value="4" ${report ? "selected" : ""}>마감일 4</option></select>
      ${action("first-report", "첫 실적 보고 보기", {
      disabled: error || empty, description: "query-reason",
      })}</div><div class="report-layout">${fixed}${current}</div>
      ${longAmount()}
      ${state.notice ? `<p class="sub">${state.notice}</p>` : ""}`,
    footer: `<p id="query-reason" class="message${report ? "" : error ? " error" : " warning"}">${reason}</p>
      ${action("query", "공고 조회", { primary: true, disabled: !report, description: "query-reason" })}
      ${action("refresh", "자료 다시 확인")}`,
  };
}

const popupContent = { plan: renderPlan, jobs: renderJobs, company: renderCompany, finance: renderFinance };

function renderPopup() {
  if (!state.popup) return "";
  const [label, title] = popupTitles[state.popup];
  const content = popupContent[state.popup]();
  return `<section class="popup" id="game-popup" data-popup="${state.popup}" aria-labelledby="pop-title">
    <div class="popup-title"><div><small>${label}</small><h1 id="pop-title" tabindex="-1" ${focusKey("popup-title")}>${title}</h1></div>
      <button type="button" data-action="close" ${focusKey("popup-close")} aria-label="팝업 닫기">×</button></div>
    <div class="popup-body">${content.body}</div>
    <div class="popup-footer">${content.footer}</div></section>`;
}

function render({ keep = true, focus, scroll } = {}) {
  const previousBody = preview.querySelector(".popup-body");
  const previousScroll = scroll ?? (keep ? previousBody?.scrollTop ?? 0 : 0);
  const active = document.activeElement;
  const previousFocus = focus ?? (keep && preview.contains(active) ? active.dataset.focus : "");
  const details = keep && previousBody ? [...previousBody.querySelectorAll("details")].map(box => box.open) : [];
  preview.className = `preview ${state.concept}`;
  preview.innerHTML = `${hud()}<div class="scene">${mapMarkup()}${taskbar()}${renderPopup()}</div>`;
  document.querySelectorAll("[data-concept]").forEach(button => {
    button.setAttribute("aria-pressed", String(button.dataset.concept === state.concept));
  });
  document.querySelectorAll("[data-screen]").forEach(button => {
    button.setAttribute("aria-pressed", String(button.dataset.screen === state.popup));
  });
  scenarioControl.value = state.scenario;
  paintMap();
  const newBody = preview.querySelector(".popup-body");
  if (newBody) {
    newBody.querySelectorAll("details").forEach((box, i) => { box.open = details[i] ?? false; });
    newBody.scrollTop = previousScroll;
  }
  if (previousFocus) {
    const target = preview.querySelector(`[data-focus="${previousFocus}"]`);
    const fallback = preview.querySelector('[data-focus="popup-title"]');
    (target?.disabled ? fallback : target)?.focus({ preventScroll: true });
  }
}

function openPopup(popup, opener = `task-${popup}`) {
  state.popup = popup === "map" ? null : popup;
  state.notice = "";
  state.returnTo = null;
  state.opener = opener;
  render({ keep: false, focus: state.popup ? "popup-title" : opener });
}

function closePopup() {
  if (state.returnTo) {
    const prev = state.returnTo;
    state.popup = prev.popup;
    state.returnTo = null;
    render({ keep: false, focus: prev.focus, scroll: prev.scroll });
    preview.querySelectorAll("details").forEach((box, i) => { box.open = prev.details[i] ?? false; });
    const body = preview.querySelector(".popup-body");
    if (body) body.scrollTop = prev.scroll;
  } else {
    state.popup = null;
    render({ keep: false, focus: state.opener });
  }
}

function follow(source) {
  const body = preview.querySelector(".popup-body");
  state.returnTo = {
    popup: state.popup, focus: source, scroll: body.scrollTop,
    details: [...body.querySelectorAll("details")].map(box => box.open),
  };
  state.popup = "jobs";
  render({ keep: false, focus: "popup-title" });
}

function stationSelect(id, key) {
  if (!stationById.has(id)) return;
  state.station = id;
  state.notice = "";
  if (state.popup !== "plan") {
    state.opener = key;
    state.returnTo = null;
    state.popup = "plan";
  }
  render({ focus: key });
  const station = stationById.get(id);
  live.textContent = `${station.name}, ${station.id}, ${station.ward} 동. 계획 변경 없음.`;
}

preview.addEventListener("click", event => {
  const button = event.target.closest("button");
  if (!button || button.disabled) return;
  if (button.dataset.station) {
    stationSelect(button.dataset.station, button.dataset.focus);
    return;
  }
  if (button.dataset.task) {
    const task = button.dataset.task;
    if (task === state.popup) closePopup();
    else openPopup(task);
    return;
  }
  const selected = button.dataset.action;
  switch (selected) {
    case "close": case "back": closePopup(); break;
    case "edit": state.editing = !state.editing; render(); break;
    case "add": case "remove": case "up": case "down":
      if (state.editing && state.scenario !== "locked" && routeOperation(selected)) render();
      break;
    case "next-plan": if (!routeIssue(state.route)) follow(selected); break;
    case "query": if (state.reportVisible && !["empty", "error"].includes(state.scenario)) follow(selected); break;
    case "first-report":
      state.reportVisible = true;
      state.notice = "마감일 4 첫 실적 보고를 표시했습니다.";
      render();
      break;
    case "refresh":
      state.notice = state.scenario === "error" ? "예시 상태에서는 보고 자료 오류가 유지됩니다."
        : "표시 자료를 다시 확인했습니다.";
      render();
      break;
    case "company-finance": openPopup("finance"); break;
  }
});

document.addEventListener("keydown", event => {
  if (event.key === "Escape" && state.popup && event.target.tagName !== "SELECT") {
    event.preventDefault();
    closePopup();
  }
});
document.querySelectorAll("[data-concept]").forEach(button => button.addEventListener("click", () => {
  state.concept = button.dataset.concept;
  render();
}));
document.querySelectorAll("[data-screen]").forEach(button => button.addEventListener("click", () => {
  state.scene = button.dataset.screen === "finance" ? "operations" : "planning";
  state.reportVisible = false;
  openPopup(button.dataset.screen);
}));
preview.addEventListener("change", event => {
  if (event.target.id === "report-day") {
    state.reportVisible = event.target.value === "4";
    render();
  }
});
scenarioControl.addEventListener("change", () => {
  state.scenario = scenarioControl.value;
  state.notice = "";
  if (state.scenario === "locked") state.editing = false;
  render();
});
document.querySelector("#reset").addEventListener("click", () => {
  Object.assign(state, { scenario: "normal", station: "S12", route: [...initialRoute], revision: 6,
    editing: false, notice: "", returnTo: null, reportVisible: false });
  render({ keep: false });
});

function pointMap(width, height) {
  const narrow = width <= 690;
  const panel = preview.querySelector(".popup");
  const panelWidth = panel?.offsetWidth ?? 0;
  const occupied = narrow ? 0 : panelWidth;
  const leftPopup = state.concept !== "atlas";
  const left = Math.max(narrow ? 43 : 73, (leftPopup ? occupied + 86 : 0));
  const right = width - Math.max(narrow ? 47 : 77, (!leftPopup && occupied ? occupied + 82 : 0));
  const top = narrow ? 62 : 105;
  const bottom = narrow ? 255 : Math.max(top + 160, height - 180);
  const shift = {
    atlas: [16, -11, 4, -19, -13, 11, -6, 14, 4, -14, 9, 0],
    control: [0, 0, 0, 0, -8, -8, 12, 12, 6, 6, -8, -8],
    desk: [0, 14, 0, 14, 0, 14, 0, 14, 0, 14, 0, 14],
  }[state.concept];
  return new Map(stations.map((station, i) => [
    station.id,
    { x: left + (right - left) * station.x / 3, y: top + (bottom - top) * station.y / 2 + shift[i] },
  ]));
}

function stroke(ctx, points) {
  ctx.beginPath();
  points.forEach(({ x, y }, i) => i ? ctx.lineTo(x, y) : ctx.moveTo(x, y));
  ctx.stroke();
}

function cartography(ctx, width, height, palette) {
  ctx.strokeStyle = "#aebbab48";
  ctx.lineWidth = 1;
  for (let j = 0; j < 3; j += 1) {
    const dir = j % 2 ? 1 : -1;
    for (let i = -5; i < 36; i += 1) {
      const x = i * (j % 2 ? 74 : 52);
      const shift = (i % 4) * 9 + j * 5;
      stroke(ctx, [{ x, y: -30 }, { x: x + dir * (110 + shift), y: height * .45 },
        { x: x + dir * (200 + shift), y: height + 30 }]);
    }
  }
  const districts = [
    ["#dae8d1c5", [.03,.18,.22,.11,.31,.23,.25,.42,.11,.42]],
    ["#eae6c9cb", [.4,.04,.74,.06,.9,.2,.7,.31,.39,.25]],
    ["#e1e6d0ca", [.01,.51,.28,.47,.44,.67,.33,.92,.09,.97]],
    ["#d9e4c9cc", [.55,.43,.8,.3,1,.48,1,.92,.71,.88,.61,.73]],
  ];
  districts.forEach(([color, coordinates]) => {
    ctx.fillStyle = color;
    ctx.beginPath();
    for (let i = 0; i < coordinates.length; i += 2) {
      const x = coordinates[i] * width;
      const y = coordinates[i + 1] * height;
      if (i === 0) ctx.moveTo(x, y);
      else ctx.lineTo(x, y);
    }
    ctx.closePath();
    ctx.fill();
    ctx.strokeStyle = palette.grid;
    ctx.stroke();
  });
}

function controlGrid(ctx, width, height, palette) {
  ctx.strokeStyle = palette.grid;
  ctx.lineWidth = 1;
  for (let x = 0; x < width; x += 24) stroke(ctx, [{ x, y: 0 }, { x, y: height }]);
  for (let y = 0; y < height; y += 24) stroke(ctx, [{ x: 0, y }, { x: width, y }]);
  ctx.strokeStyle = "#3e526a";
  ctx.setLineDash([4, 3]);
  [height * .19, height * .51, height * .78].forEach(y => stroke(ctx, [{ x: 0, y }, { x: width, y }]));
  ctx.setLineDash([]);
}

function zoneDesk(ctx, width, height) {
  const colors = ["#e8d8e8", "#eddcce", "#f3e6cd", "#e3d9e5"];
  const cellW = width / 4;
  const cellH = height / 3.5;
  colors.forEach((color, i) => {
    for (let row = 0; row < 3; row += 1) {
      ctx.fillStyle = color;
      ctx.beginPath();
      const x = cellW * i + (row % 2 ? 13 : 0) - 18;
      ctx.roundRect(x, 35 + row * cellH, cellW - 15, cellH - 13, 24);
      ctx.fill();
    }
  });
}

function railPoints(start, end) {
  if (state.concept !== "control") return [start, end];
  if (Math.abs(start.x - end.x) < 2) return [start, end];
  const mid = (start.x + end.x) / 2;
  return [start, { x: mid, y: start.y }, { x: mid, y: end.y }, end];
}

function paintMap() {
  const canvas = preview.querySelector("#map-art");
  if (!canvas) return;
  const { width, height } = canvas.getBoundingClientRect();
  if (!width || !height) return;
  const scale = window.devicePixelRatio || 1;
  canvas.width = Math.round(width * scale);
  canvas.height = Math.round(height * scale);
  const ctx = canvas.getContext("2d");
  ctx.scale(scale, scale);
  const palette = concepts[state.concept];
  ctx.fillStyle = palette.background;
  ctx.fillRect(0, 0, width, height);
  if (state.concept === "atlas") cartography(ctx, width, height, palette);
  if (state.concept === "control") controlGrid(ctx, width, height, palette);
  if (state.concept === "desk") zoneDesk(ctx, width, height);
  const points = pointMap(width, height);
  ctx.lineJoin = "round";
  ctx.lineCap = "round";
  ctx.strokeStyle = palette.connection;
  ctx.lineWidth = 1.5;
  ctx.setLineDash([4, 6]);
  links.forEach(([a, b]) => stroke(ctx, railPoints(points.get(a), points.get(b))));
  ctx.setLineDash([]);
  ctx.strokeStyle = palette.route;
  ctx.lineWidth = state.concept === "control" ? 5 : 7;
  const route = visibleRoute();
  route.slice(1).forEach((id, i) => {
    const prior = route[i];
    if (!connected(prior, id)) ctx.setLineDash([8, 6]);
    else ctx.setLineDash([]);
    stroke(ctx, railPoints(points.get(prior), points.get(id)));
  });
  ctx.setLineDash([]);
  ctx.fillStyle = palette.labels;
  ctx.font = "700 11px Consolas, monospace";
  [["G01", "S01"], ["G02", "S03"], ["G03", "S05"], ["G04", "S07"]].forEach(([district, id]) => {
    const { x, y } = points.get(id);
    ctx.fillText(district, x - 15, y - 32);
  });
  preview.querySelectorAll("[data-map-node]").forEach(button => {
    const point = points.get(button.dataset.mapNode);
    button.style.left = `${point.x}px`;
    button.style.top = `${point.y}px`;
  });
}

new ResizeObserver(paintMap).observe(preview);
render({ keep: false });
