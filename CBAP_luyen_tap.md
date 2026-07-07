# CBAP — Ngân hàng luyện tập (điểm yếu hay sai)

> Câu hỏi tiếng Anh mô phỏng CBAP · giải thích tiếng Việt · đối chiếu BABOK v3.
> Cách dùng: che phần "Đáp án" ở cuối mỗi batch, tự làm, rồi dò lại.

| Batch | Chủ đề | Số câu |
|---|---|---|
| A | NFR categories | 12 |
| B | Measure(8.1) vs Analyze(8.2) + sequencing Ch.8 | 10 |
| C | Verify(7.2) / Validate(7.3) / Approve(5.5) + đặc tính chất lượng | 10 |
| D | Solution(8.3) vs Enterprise(8.4) Limitation | 8 |
| E | Trộn (NFR/8.x/Trace/Technique/Allocation/Prio/Need) | 15 |
| F | BA Planning & Governance (predictive vs adaptive, communication, tools) | 3 |
| G | Classification & Validation (Assumption vs Constraint, FR/NFR, Validate elements) | 3 |
| H | RLCM · Techniques · Analysis (Prioritize, Abstraction, Interface, Calculation, Risk) | 5 |
| I | Assess Enterprise Limitations (8.4) — 4 element + change management | 7 |
| J | Plan BA Information Management (3.4) — 6 element | 7 |
| K | Measure Solution Performance (8.1) — element, input/output, sampling/skew | 12 |
| L | SMART business objectives (Define Future State 6.2) | 7 |
| M | Verify Requirements — 9 đặc tính chất lượng (7.2.4.1) | 10 |

---

## 🔑 Bảng tra nhanh (ôn trước khi làm)

**Measure vs Analyze:** ĐÃ CÓ số → Analyze (8.2) · CHƯA CÓ số → Measure (8.1).
**Solution vs Enterprise Limit:** lỗi TRONG phần mềm → 8.3 · phần mềm ổn nhưng policy/culture/tổ chức cản → 8.4.
**Chuỗi Ch.8:** Measure → Analyze → Assess Limitations → Recommend. ("Improve Solution Performance" = tên BỊA).
**Verify/Validate/Approve:** right FORM (7.2) · right VALUE (7.3) · right SIGN-OFF theo governance (5.5).
**9 đặc tính chất lượng requirement (Verify 7.2.4):** Atomic (không phân rã tiếp được) · Complete · Consistent · Concise · Feasible · Unambiguous · Testable · Prioritized · Understandable. Verb gộp nhiều hành động ("Manage/Handle/Process") → vi phạm **Atomic** (≠ unclear/understandable).
**Allocation:** tiền đề = Solution approach đã xác định (tạo ra component/release). KHÔNG phải "validated".
**Trace relationship:** capability→detailed = Derive · code→req = Satisfy · test→req = Validate · req cần req = Depends.
**Technique:** Scorecard(đo performance) vs Capability(mô tả abilities); Decision Analysis(chọn 1 lần) vs Decision Modelling(logic lặp lại); Functional Decomposition(có cấu trúc, define scope) vs Mind Map(tự do).
**Prioritization:** low risk of CHANGING = Stability · time-critical/deadline = Urgency (≠ Impact).
**Assumption vs Constraint:** dự báo/kỳ vọng CHƯA kiểm chứng, hướng tương lai = Assumption · giới hạn ĐÃ áp đặt, bắt buộc (luật hiện hành, budget, deadline cứng) = Constraint. Từ khóa: *predicted/expected/likely* → Assumption · *must/cannot/imposed/required by* → Constraint.
**Predictive vs Adaptive:** formal · upfront · sign-off · change control chặt · RACI = Predictive(Waterfall) · backlog grooming · sprint · iteration · ưu tiên linh hoạt · informal = Adaptive(Agile/SAFe). Thấy "groomed backlog" trong ngữ cảnh Waterfall → loại phần tử đó.
**Interface vs System:** giao tiếp/protocol/định dạng dữ liệu GIỮA CÁC HỆ THỐNG = Interface Analysis (10.24). "System analysis" KHÔNG phải kỹ thuật BABOK v3 → luôn loại.
**BA Performance Assessment:** best practices / lessons learned / what worked well → feed vào Plan BA Approach (3.1). Nguồn cải tiến cách làm BA.
**SMART business objectives (Define Future State 6.2):** Specific (cụ thể cái gì/dịch vụ nào) · Measurable (đo được bằng số/metric) · Achievable (khả thi với nguồn lực/ràng buộc) · Relevant (align với vision/mission/goals, đáng làm) · Time-bounded (có mốc thời gian). Bẫy: **"Specialized" KHÔNG phải SMART** (đúng là Specific). Align vision/mission → **Relevant** · có deadline → **Time-bounded** · con số theo dõi → **Measurable**.
**3 element của Measure Solution Performance (8.1) — thứ tự Define → Validate → Collect:** Define Solution Performance Measures (chọn chỉ số từ business objectives; định lượng HOẶC định tính) · Validate Performance Measures (chốt với stakeholder rằng chỉ số phản ánh đúng giá trị) · Collect Performance Measures (thu số liệu thực). Để ĐÁNH GIÁ performance cần **metrics = INPUT**; assessment/kết quả đánh giá = **OUTPUT** (đừng chọn output làm cái "cần có"). **KPI** = đo mức đạt business objective.
**2 nguồn "skew" (BABOK nguyên văn):** sample size quá NHỎ → *"skew the results and lead to inaccurate conclusions"* = **Volume** (Collect, 8.1) · time period bất thường → *"skewed trends/anomalies"* = **Timing** (Analyze, 8.2). Đề hỏi "skewed results + inaccurate conclusion" → **Volume**; hỏi "skewed trends/anomalies theo thời gian" → **Timing/Analyze**.
**6 element của Plan BA Information Management (3.4):** Organize BA Information (cấu trúc: dễ tìm/không xung đột/không trùng + xét **size & complexity of change**) · Level of Abstraction (mức chi tiết theo audience) · Plan Traceability Approach (mức truy vết theo complexity/risk/cost-benefit) · Plan for Requirements Reuse (req nào tái dùng: regulatory/contractual) · Storage and Access (lưu ở đâu, tool/repository, cách truy cập) · Requirements Attributes (metadata VỀ requirement: source/priority/status/owner). *Attributes = thông tin VỀ req · Storage&Access = nơi/cách lưu.*
**4 element của Assess Enterprise Limitations (8.4):** Culture Assessment (values/beliefs/norms có cần đổi? staff hiểu mục đích?) · Stakeholder Impact Analysis (job/task/location của NHÓM nào bị ảnh hưởng, mức độ nào) · Organizational Structure Changes (reporting lines, merge/split phòng ban) · Operational Assessment (policy/procedure/năng lực để VẬN HÀNH giải pháp lâu dài sau go-live). Từ khóa "impact to staff / cultural / willingness to change" → Culture Assessment.

---

## Batch A — NFR categories (12 câu)

**A1.** System X goes offline 3 hours nightly for batch jobs; System Y stays operational 24/7 with rare outages. Clinicians need round-the-clock access. Y's advantage is:
A. Scalability  B. Availability  C. Maintainability  D. Usability

**A2.** System M handles up to 10,000 shipments/day and is near that limit; volumes will double next year and a stakeholder worries it can't cope. The concern is:
A. Capacity  B. Scalability  C. Availability  D. Reliability

**A3.** A web app works in one browser but breaks in others; it must display well across all browsers. This is:
A. Scalability  B. Security  C. Stability  D. Portability

**A4.** System A is loved because it is intuitive and needs almost no training. A's strength is:
A. Usability  B. Reliability  C. Compatibility  D. Performance

**A5.** System A's code is very modular, so new features can be added cheaply and flexibly. This describes:
A. Scalability  B. Maintainability  C. Availability  D. Capacity

**A6.** Regulatory changes will mandate features neither system supports; the new system must meet these legal rules. Primarily about:
A. Compliance  B. Security  C. Performance  D. Portability

**A7.** A payments platform must protect cardholder data with encryption and strict access control. Which NFR?
A. Reliability  B. Security  C. Availability  D. Usability

**A8.** A new API must exchange data seamlessly with existing billing and CRM systems. Emphasized NFR?
A. Portability  B. Compatibility  C. Scalability  D. Maintainability

**A9.** Users complain the checkout page takes 8 seconds to load; the target is under 2 seconds. Which NFR is failing?
A. Performance/Efficiency  B. Availability  C. Capacity  D. Compatibility

**A10.** A trading system must not lose a single transaction and must recover instantly from a server fault. Which NFR?
A. Usability  B. Reliability  C. Portability  D. Compliance

**A11.** A reporting tool currently supports 500 concurrent users, the maximum its license and hardware allow today. The stated 500-user limit is a matter of:
A. Scalability  B. Capacity  C. Availability  D. Security

**A12.** The system must let a blind user complete tasks using a screen reader, per accessibility standards. Which NFR best fits?
A. Usability  B. Portability  C. Reliability  D. Security

### Đáp án Batch A
- A1 **B Availability** — offline vs 24/7 uptime.
- A2 **B Scalability** — lo về xử lý khi volume TĂNG/gấp đôi. (Capacity = giới hạn hiện tại.)
- A3 **D Portability** — chạy đa trình duyệt/môi trường.
- A4 **A Usability** — intuitive/ít training.
- A5 **B Maintainability** — modular, dễ modify (≠ Usability).
- A6 **A Compliance** — regulatory/legal mandated.
- A7 **B Security** — encryption/access control.
- A8 **B Compatibility** — trao đổi/tương tác hệ thống khác.
- A9 **A Performance** — response/load time.
- A10 **B Reliability** — không mất giao dịch, recover từ fault.
- A11 **B Capacity** — giới hạn TỐI ĐA hiện tại (≠ Scalability = khả năng tăng).
- A12 **A Usability/Accessibility** — người dùng hoàn thành tác vụ; accessibility là nhánh của usability.

---

## Batch B — Measure vs Analyze + Sequencing Ch.8 (10 câu)

**B1.** A portal launched 3 weeks ago; no "good performance" defined, no data captured. The BA first works with stakeholders to define success indicators and set up their capture.
A. Analyze Performance Measures  B. Measure Solution Performance  C. Assess Solution Limitations  D. Recommend Actions

**B2.** A BA already gathered 6 months of metrics (in a dashboard) and now interprets them against the 70% target to find any gap.
A. Measure Solution Performance  B. Analyze Performance Measures  C. Assess Enterprise Limitations  D. Approve Requirements

**B3.** The BA weighs the relative importance of security vs. speed/convenience for a fast-lane process, in relation to value delivered.
A. Assess Solution Limitations  B. Analyze Performance Measures  C. Improve Solution Performance  D. Assess Enterprise Limitations

**B4.** Numbers collected last month show the solution is 20% faster (target 15%); the BA explains what this means vs. target, concluding it exceeds expectations.
A. Measure Solution Performance  B. Analyze Performance Measures  C. Assess Solution Limitations  D. Recommend Actions

**B5.** Working from business objectives, the BA decides which indicators to capture, how often, and sets up collection. No metrics exist yet.
A. Analyze Performance Measures  B. Recommend Actions  C. Measure Solution Performance  D. Assess Enterprise Limitations

**B6.** Data is measured and analyzed; the cause is a cheap-to-fix internal solution limitation with high payback. Sponsor asks "what do you recommend?"
A. Analyze Performance Measures  B. Assess Solution Limitations  C. Recommend Actions to Increase Solution Value  D. Measure Solution Performance

**B7.** Correct order of Solution Evaluation tasks:
A. Analyze → Measure → Recommend → Assess Limitations  B. Measure → Analyze → Assess Limitations → Recommend  C. Assess Limitations → Measure → Analyze → Recommend  D. Recommend → Measure → Analyze → Assess Limitations

**B8.** Slightly below target due to a minor low-cost, high-payback config fix already found. Most appropriate recommendation:
A. Retire  B. Replace  C. Enhance by correcting the configuration  D. Do nothing

**B9.** The BA has a spreadsheet of raw adoption figures and must determine whether the solution is contributing the desired value; the figures alone don't indicate this yet. Best next step:
A. Replace the solution  B. Identify and collect more measurements  C. Increase efficiency  D. Lower expectations

**B10.** Measured + analyzed a solution; determined the cause lies in external enterprise factors. Next logical step:
A. Measure again  B. Recommend Actions to Increase Solution Value  C. Verify Requirements  D. Prioritize Requirements

### Đáp án Batch B
- B1 **B Measure** — chưa có số, đang định nghĩa/thiết lập.
- B2 **B Analyze** — đã có số, so target.
- B3 **B Analyze** — cân trade-off/relative importance (risk vs value). ("Improve Solution Performance" bịa.)
- B4 **B Analyze** — số đã có, diễn giải vs target.
- B5 **C Measure** — no data yet + define/collect.
- B6 **C Recommend** — Measure/Analyze/Assess đã xong → đề xuất.
- B7 **B** — Measure→Analyze→Assess Limitations→Recommend.
- B8 **C Enhance** — rẻ + payback cao. (Do nothing chỉ khi effort>value.)
- B9 **B Collect more** — §8.1: measure hiện tại không đủ chứng minh value → thu thêm.
- B10 **B Recommend** — sau assess limitation → recommend.

---

## Batch C — Verify / Validate / Approve (8 câu)

**C1.** Reviewer checks requirements are clearly written, correct notation, consistent, no ambiguities — not yet judging value.
A. Validate  B. Verify  C. Approve  D. Prioritize

**C2.** Sponsor wants assurance each requirement contributes to the objective of increasing repeat purchases; BA reviews each against business objectives/benefits.
A. Verify  B. Validate  C. Approve  D. Trace

**C3.** Requirements already verified & validated; the change control board (per governance) must formally sign off so build is funded.
A. Verify  B. Validate  C. Approve  D. Assess Requirements Changes

**C4.** BA confirms requirement text is complete, unambiguous, and follows template standards.
A. Verify  B. Validate  C. Approve  D. Maintain

**C5.** Stakeholders with authority defined in the governance approach give formal agreement to a requirement set, authorizing downstream work.
A. Validate  B. Approve  C. Verify  D. Trace

**C6.** BA assesses whether a requirement delivers enough value to justify its implementation cost, aligning to future state.
A. Verify  B. Approve  C. Validate  D. Prioritize

**C7.** A quality check ensures matrices and modelling notation are used correctly and consistently within the requirements package.
A. Verify  B. Validate  C. Approve  D. Trace

**C8.** A package is complete and verified; before build, designated stakeholders must formally agree per the decision rules set earlier.
A. Verify  B. Trace  C. Approve  D. Validate

**C9.** Before selecting a design solution, a company wants to confirm that its stakeholder, solution, and transition requirements all align to the business requirements, and that the proposed design will satisfy those requirements. Which process is the BA completing?
A. Requirements Verification  B. Requirements Validation  C. Requirements Engineering  D. Requirements Elicitation

**C10.** Stakeholder S provides the requirement "The system should be able to manage schedule." The project glossary does not define the verb "manage", and the term could reasonably be broken down into several more specific actions. The requirement needs revision because it is:
A. Not clear  B. Not atomic  C. Not testable  D. Not understandable

### Đáp án Batch C
- C1 **B Verify** — chất lượng cách viết, chưa xét value.
- C2 **B Validate** — xét giá trị/mục tiêu.
- C3 **C Approve** — formal sign-off per governance (V&V đã xong).
- C4 **A Verify** — complete/unambiguous/template = form.
- C5 **B Approve** — authority per governance + formal agreement + authorize.
- C6 **C Validate** — delivers value / justify cost.
- C7 **A Verify** — correct notation/matrices = quality.
- C8 **C Approve** — formal agreement per decision rules trước build.
- C9 **B Validation** — đảm bảo requirements/design **align với business requirements** & mang lại giá trị nghiệp vụ = Validate Requirements (7.3). Verify (A) = chất lượng/well-formed; Engineering (C) = ngành rộng, không phải task BABOK; Elicitation (D) = thu thập, không xác nhận alignment.
- C10 **B Not atomic** — "Manage" gộp nhiều hành động (add/edit/delete schedule…), phân rã tiếp được → vi phạm đặc tính **Atomic** (7.2.4). KHÔNG phải "not clear/understandable" (stakeholder vẫn hiểu nghĩa) hay "not testable" (test được sau khi phân rã). *Bẫy: verb rộng "manage" dễ khiến chọn "not clear".*

---

## Batch D — Solution (8.3) vs Enterprise (8.4) Limitation (8 câu)

**D1.** New scheduling system meets all functional reqs, no defects, but wait-time targets missed because a policy requires manual supervisor approval of every change.
A. Assess Solution Limitations  B. Measure  C. Assess Enterprise Limitations  D. Analyze

**D2.** Route software crashes at peak and gives wrong estimates; surrounding processes/staff operate as designed. BA analyzes why value isn't realized.
A. Assess Enterprise Limitations  B. Assess Solution Limitations  C. Recommend Actions  D. Measure

**D3.** Online banking works flawlessly; adoption is low due to employee resistance and an unchanged reward structure. BA examines these org factors.
A. Solution limitations  B. Enterprise limitations  C. Performance measures  D. Requirements architecture

**D4.** Procurement system delivers 60% of savings; causes: (1) approval-module defect, (2) finance won't retire spreadsheet. Sponsor asks to focus on what's wrong WITH THE SYSTEM ITSELF.
A. Assess Enterprise Limitations  B. Analyze  C. Assess Solution Limitations  D. Recommend Actions

**D5.** A CRM works technically but the value case fails because a legacy department process duplicates all data entry and won't be decommissioned. This is assessing:
A. Solution limitations  B. Enterprise limitations  C. Performance measures  D. Solution scope

**D6.** A new database repeatedly produces invalid outputs below acceptable quality; the BA needs a technique to identify the solution limitations behind this.
A. Risk Analysis and Management  B. Root Cause Analysis  C. Acceptance and Evaluation Criteria  D. Business Rules Analysis

**D7.** A retailer's inventory system times out and returns incorrect stock counts during peak hours; enterprise processes and staff work as designed. Which task?
A. Assess Solution Limitations  B. Measure Solution Performance  C. Recommend Actions  D. Assess Enterprise Limitations

**D8.** Software is fine, but a compliance department outside the solution refuses to change a manual sign-off step, blocking the expected cycle-time value. Which task?
A. Assess Solution Limitations  B. Assess Enterprise Limitations  C. Analyze Performance Measures  D. Measure Solution Performance

### Đáp án Batch D
- D1 **C Enterprise** — phần mềm ổn, policy cản (external).
- D2 **B Solution** — crash/wrong output internal.
- D3 **B Enterprise** — resistance/reward structure = org factors.
- D4 **C Solution** — câu hỏi khóa "system itself" → defect internal.
- D5 **B Enterprise** — quy trình tổ chức bên ngoài cản.
- D6 **B Root Cause Analysis** — technique tìm nguyên nhân gốc của solution limitation (§8.3).
- D7 **A Solution** — timeout/wrong count internal, tổ chức ổn.
- D8 **B Enterprise** — phần mềm ổn, phòng compliance (external) cản.

---

## Batch E — Trộn mô phỏng thi (15 câu)

**E1.** A requirement 'System shall encrypt passwords using AES-256' is linked back to the broader stakeholder requirement 'Customer data must be protected', recording that the detailed one was elaborated from the broader one. This relationship is:
A. Satisfy  B. Depends  C. Derive  D. Validate

**E2.** A login component is recorded as implementing a specific functional requirement. This relationship is:
A. Derive  B. Satisfy  C. Depends  D. Validate

**E3.** A requirement is linked to the test case that confirms whether the solution fulfills it. This relationship is:
A. Validate  B. Verify  C. Derive  D. Depends

**E4.** A bank wants a stable, technology-independent view of what the organization does (e.g. 'Process Payments') so it can target where to invest. Which technique fits best?
A. Balanced Scorecard  B. Process Modelling  C. Business Capability Analysis  D. Functional Decomposition

**E5.** A team must select one vendor among three by scoring each against weighted criteria such as cost, risk, and scalability. Which technique should they use?
A. Decision Modelling  B. Estimation  C. Decision Analysis  D. Balanced Scorecard

**E6.** SMEs answer structured questions about the major processes and activities so the BA can build a deliverable that helps define the solution scope. Which technique is being used?
A. SWOT  B. Mind Mapping  C. Functional Decomposition  D. Decision Modelling

**E7.** Before assigning approved requirements to components and to two planned releases, what must already be in place?
A. All requirements validated  B. Traceability matrix full  C. Solution approach determined  D. Architecture approved

**E8.** Which missing condition would most directly prevent the allocation of requirements from starting?
A. Some requirements not validated  B. Matrix 80% done  C. Solution approach not determined  D. Lessons-learned not held

**E9.** An SME says to focus first on the requirements that are clearly written, agreed by all, and unlikely to change. Which prioritization factor is being applied?
A. Risk  B. Cost  C. Penalty  D. Stability

**E10.** A security loophole is exposing data continuously, and a cheap, low-effort fix already exists. Which factor most compellingly justifies acting on it right now?
A. Cost  B. Schedule  C. Impact  D. Urgency

**E11.** A project manager insists 'customers leave because our app is outdated', but others disagree with that explanation. What is the most important characteristic of a well-formed business need here?
A. Describes future state  B. Specifies the app redesign  C. Quantifies technical requirements  D. States the problem independently of any solution

**E12.** An executive says 'we want to be more modern and efficient.' To make success judgeable, what should be defined as part of the future state?
A. Traceability matrix  B. Specific measurable business objectives  C. Vendor shortlist  D. Solution feature list

**E13.** A newly deployed solution has no metrics yet; the BA works with stakeholders to define success indicators and set up their capture. Which task is this?
A. Measure Solution Performance  B. Analyze Performance Measures  C. Assess Solution Limitations  D. Recommend Actions

**E14.** The software works flawlessly, but a corporate approval policy adds several days to each cycle and is blocking the expected value. Which task should the BA perform?
A. Assess Solution Limitations  B. Assess Enterprise Limitations  C. Measure Solution Performance  D. Analyze Performance Measures

**E15.** Requirements have been verified and validated; the governance body must now formally sign off so the build can be funded. Which task is this?
A. Verify  B. Validate  C. Approve  D. Trace

### Đáp án Batch E
- E1 *(Trace)* **C Derive** — khác cấp trừu tượng.
- E2 *(Trace)* **B Satisfy** — component→req.
- E3 *(Trace)* **A Validate** — req↔test case.
- E4 *(Technique)* **C Business Capability Analysis**.
- E5 *(Technique)* **C Decision Analysis** — chọn 1 lần, weighted matrix.
- E6 *(Technique)* **C Functional Decomposition** — define scope, có cấu trúc.
- E7 *(Allocation)* **C Solution approach determined**.
- E8 *(Allocation)* **C Solution approach not determined** — blocker.
- E9 *(Prioritization)* **D Stability** — low risk of CHANGING.
- E10 *(Prioritization)* **D Urgency** — time-critical, ≠ Impact.
- E11 *(Need)* **D** — độc lập giải pháp (tránh premature solutioning).
- E12 *(Need)* **B** — SMART business objectives.
- E13 *(Solution Eval 8.x)* **A Measure** — no metrics, define+collect.
- E14 *(Solution Eval 8.x)* **B Enterprise Limitation** — policy external.
- E15 *(VVA)* **C Approve** — formal sign-off per governance.

## Batch F — BA Planning & Governance (3 câu)

**F1.** When an organization is using a change-driven approach to business analysis, how are communications managed?
A. Focus more on the frequency of communication  B. Typically use face-to-face channels  C. Focus more on formal communications  D. Are all ad hoc

**F2.** An analyst talks to the other two analysts in the company and learns they don't yet employ a consistent business analysis approach. He arranges for them to describe their best practices and situations where things worked out especially well. Which tool is the analyst applying?
A. Business Policies  B. Stakeholder Engagement Approach  C. Business Analysis Performance Assessment  D. Business rules

**F3.** The main architecture analysis will use Waterfall; individual teams will then use SAFe or Scrum. Which statements suit the Waterfall phase? (a) Decision Making via RACI; (b) Change Control Process (request→evaluate→prioritize→document→authorize); (c) Prioritization from a **groomed backlog** by cost/risk/value; (d) Plan for Approvals — managers sign off each activity/change.
A. a, c, d  B. a, b, d  C. a, b only  D. c, d only

### Đáp án Batch F
- F1 **A Frequency** — change-driven = tương tác thường xuyên, informal. (C formal = plan-driven; D "all ad hoc" tuyệt đối hóa → sai.) *KA: BAP&M · Plan BA Communication.*
- F2 **C BA Performance Assessment** — gom best practices/lessons learned để xây approach nhất quán (feed vào 3.1 Plan BA Approach). Từ khóa "best practices / worked well".
- F3 **B (a, b, d)** — (c) "groomed backlog" là Agile → loại. Predictive = RACI + change control formal + sign-off. Mọi đáp án chứa (c) hoặc bỏ (d) đều sai.

---

## Batch G — Classification & Validation (3 câu)

**G1.** A BA interviewed an industry thought leader who **predicted** that many regulations currently imposed by the government **will change very soon**. The BA documented these inputs as they will impact strategic initiatives. What specific element of requirement validation is being executed?
A. Identify constraints  B. Define measurable evaluation criteria  C. Identify assumptions  D. Evaluate alignment with solution scope

**G2.** A BA elicited requirements; a subset refers to judging system performance such as efficiency, capacity, security, and scalability. What technique examines and groups these?
A. Functional decomposition  B. Scope model  C. Trace requirements  D. Non-functional requirements analysis

**G3.** "The system must encrypt applicant financial data both at rest and in transit." This is:
A. A functional requirement  B. A business rule  C. A non-functional (security) requirement  D. A transition requirement

### Đáp án Batch G
- G1 **C Identify assumptions** — dự báo tương lai CHƯA kiểm chứng = assumption (≠ constraint = giới hạn ĐÃ áp đặt). *Element của Task 7.3 Validate Requirements: Identify Assumptions · Define Measurable Evaluation Criteria · Evaluate Alignment with Solution Scope. "Identify constraints" KHÔNG thuộc 7.3 → bẫy.*
- G2 **D NFR Analysis** — efficiency/capacity/security/scalability = quality attributes → phân tích & nhóm bằng NFR Analysis.
- G3 **C NFR (security)** — encrypt at rest + in transit = thuộc tính bảo mật; áp mọi lúc, không riêng lúc trao đổi → không phải interface/functional. (Interface là 1 nhánh con của NFR, nhưng câu này là security.)

---

## Batch H — RLCM · Techniques · Analysis (4 câu)

**H1.** A BA is eliciting requirements. Not all requirements can be implemented by the deadline due to complexity. What must the BA do to ensure maximum benefit for stakeholders?
A. Ensure users are trained based on requirements  B. Apply quality control on requirements  C. Utilize a requirements documentation template  D. Maintain requirements based on priority

**H2.** Sales order processing: established products follow stable multi-year patterns; new **seasonal** products vary and are "different every year". How must the BA manage the requirements in the long term?
A. Reference specific departments for the seasonal products  B. Reference specific departments for the established products  C. Use a high level of abstraction for the seasonal products (less subject to revision)  D. Use a high level of abstraction for the established products

**H3.** A business analyst is implementing a payment system (PS) that must interact with several other systems already in place. The BA needs to define how the PS and those external systems will exchange data and communicate with one another. Which technique should the BA use?
A. Vertical prototyping  B. Interface analysis  C. Concept modelling  D. System analysis

**H4.** Mortgage Closure Process: Transactions 30 · Documentation rejects 3 · Verification 0 · Collateral 0 · Funding rejects 3 · Successes 24 · Rate 80%. If documentation checklists eliminate the documentation rejects, the new success rate is:
A. 90%  B. 85%  C. 10%  D. 20%

**H5.** Domain SME Q decided to leave organization B while the requirements were being reviewed with senior management. Business Analyst Q had not lined up any other domain SME to provide clarifications on the requirements, and the work is now stalled. This happened due to:
A. Improper stakeholder identification  B. Improper stakeholder management  C. Improper risk identification  D. Improper risk mitigation

### Đáp án Batch H
- H1 **D Maintain by priority** — deadline + "maximum benefit" → ưu tiên theo giá trị giao trước. (Train/QC/template đều là việc đúng nhưng sai bối cảnh.) *KA: RLCM · Prioritize Requirements.*
- H2 **C Abstraction cho seasonal** — cái gì hay ĐỔI (seasonal, "different every year") thì viết trừu tượng để ít phải sửa. D áp nhầm vào established (vốn đã ổn định). *KA: RLCM · Maintain Requirements.*
- H3 **B Interface Analysis** (đúng chuẩn BABOK v3, 10.24). "System analysis" không tồn tại trong BABOK → đáp án D của ExamPrince sai. Từ khóa "protocol/giao tiếp giữa các hệ thống" → Interface Analysis.
- H4 **A 90%** — loại 3 documentation rejects → thành công 24+3=27 → 27/30 = 90%. KHÔNG đụng funding rejects. (10%/20% là tỷ lệ reject, bẫy.) *KA: Solution Evaluation / Process Analysis.*
- H5 **C Improper risk identification** — SME ĐÃ được xác định & tham gia (loại A stakeholder identification); việc rời đi là một RỦI RO xảy ra, không phải lỗi quản lý stakeholder (loại B). Vì rủi ro "SME chủ chốt có thể nghỉ, chưa có người dự phòng" **chưa bao giờ được nhận diện** nên không thể lập kế hoạch ứng phó. Không thể *mitigate* (D) một rủi ro chưa *identify* → **identification phải đứng trước mitigation**. *Technique: Risk Analysis and Management — Risk Identification.*

## Batch I — Assess Enterprise Limitations: 4 element (7 câu)

**I1.** The CEO presents a new corporate strategy introducing a new system, and expresses concern about the **impact to the staff** once the strategy is implemented. What must the BA do to address the CEO's concern?
A. Ensure requirements are easily accessible  B. Perform a cost-benefit analysis of the strategy  C. Align the new capabilities to the company's architecture  D. Identify required cultural changes

**I2.** A regional bank is deploying an automated loan-approval platform. The BA is asked to determine, for every affected department, how daily tasks, individual workloads, and the physical locations where work is carried out will change, and how severely each group is affected. What is the BA performing?
A. Enterprise Culture Assessment  B. Stakeholder Impact Analysis  C. Organizational Structure Changes  D. Operational Assessment

**I3.** Before endorsing go-live, the BA checks whether the operations team will have the procedures, tooling, and trained support personnel required to keep the new solution running reliably every day once the project team is disbanded. What is the BA assessing?
A. Operational Assessment  B. Stakeholder Impact Analysis  C. Enterprise Culture Assessment  D. Organizational Structure Changes

**I4.** To run the new system, the company will dissolve two existing units, stand up a shared-services group, and redraw several reporting lines. The BA must evaluate how far-reaching these changes to the organization are. What is the BA assessing?
A. Enterprise Culture Assessment  B. Operational Assessment  C. Organizational Structure Changes  D. Stakeholder Impact Analysis

**I5.** Six months after launching a new "digital-first" way of working, adoption remains low. Staff privately disagree with the assumptions the new approach is built on and openly question why it was introduced. The BA must determine what has to change for the workforce to accept it. What should the BA assess?
A. Stakeholder Impact Analysis  B. Enterprise Culture Assessment  C. Organizational Structure Changes  D. Operational Assessment

**I6.** A newly deployed CRM passes every functional test with no defects, yet the expected benefits are not being realized. Early investigation indicates the surrounding organization cannot absorb the change. Which task should the BA perform to understand why the value is not being achieved?
A. Assess Solution Limitations  B. Measure Solution Performance  C. Assess Enterprise Limitations  D. Analyze Performance Measures

**I7.** While assessing enterprise readiness, the BA keeps two questions separate: first, how specific staff groups' tasks and workloads will change; second, whether the organization's shared values and beliefs need to shift. These two questions are addressed respectively by:
A. Culture Assessment; Operational Assessment  B. Stakeholder Impact Analysis; Enterprise Culture Assessment  C. Operational Assessment; Organizational Structure Changes  D. Organizational Structure Changes; Stakeholder Impact Analysis

### Đáp án Batch I
- I1 **D Identify required cultural changes** — "impact to staff once implemented / willingness to change" = Enterprise Culture Assessment (8.4.4.1). (A info-mgmt, B kinh tế, C technical-fit — sai bối cảnh people-impact.)
- I2 **B Stakeholder Impact Analysis** (8.4.4.2) — job categories/tasks/locations của từng NHÓM bị ảnh hưởng.
- I3 **A Operational Assessment** (8.4.4.4) — năng lực VẬN HÀNH lâu dài sau go-live (policy/procedure/support).
- I4 **C Organizational Structure Changes** (8.4.4.3) — merge team + đổi reporting lines.
- I5 **B Enterprise Culture Assessment** (8.4.4.1) — values/beliefs/norms + hiểu mục đích (≠ Stakeholder Impact = task/workload).
- I6 **C Assess Enterprise Limitations** (8.4) — phần mềm ổn nhưng tổ chức không hấp thụ được → task bao trùm là 8.4 (≠ 8.3 Solution Limitations = lỗi trong phần mềm).
- I7 **B** — (1) task/workload nhóm = Stakeholder Impact Analysis · (2) shared values = Enterprise Culture Assessment. *Cặp phân biệt kinh điển: Stakeholder Impact = "AI làm gì đổi" · Culture = "niềm tin/giá trị có đổi".*

## Batch J — Plan BA Information Management (3.4): 6 element (7 câu)

**J1.** A BA has structured the business analysis information so it is easy to find, does not conflict with other information, and is not duplicated unnecessarily. Which additional factor must the BA take into account when deciding how to structure this information?
A. The number of stakeholders to be consulted  B. The size and complexity of the change  C. The governance and engagement approach to be used  D. The level of experience with the repository tool

**J2.** A BA must present the same set of requirements to two audiences: an executive steering committee that needs only a high-level summary, and a development team that needs fine-grained detail. Deciding how much detail to present to each group is part of:
A. Storage and Access  B. Level of Abstraction  C. Requirements Attributes  D. Plan for Requirements Reuse

**J3.** A BA must decide where the requirements will be kept, in what format, and how each stakeholder group will be able to retrieve them throughout the initiative. This decision is part of:
A. Storage and Access  B. Organize Business Analysis Information  C. Requirements Attributes  D. Level of Abstraction

**J4.** For each requirement, the BA plans to record supporting details such as its source, owner, priority, status, and complexity — information about the requirement rather than the requirement itself. The BA is planning:
A. Requirements Attributes  B. Plan Traceability Approach  C. Level of Abstraction  D. Storage and Access

**J5.** Some requirements, such as regulatory and contractual rules, will stay relevant well beyond the current project. The BA decides how to preserve them so future initiatives can use them again. This is:
A. Organize Business Analysis Information  B. Plan for Requirements Reuse  C. Storage and Access  D. Plan Traceability Approach

**J6.** On a highly regulated, high-risk program, the BA weighs the cost and benefit of tracing requirements and decides how rigorously the relationships among requirements will be tracked. This decision is:
A. Requirements Attributes  B. Plan Traceability Approach  C. Storage and Access  D. Level of Abstraction

**J7.** A BA is establishing which metadata fields to capture for every requirement and, as a separate decision, which repository tool will hold the requirements. These two decisions correspond respectively to:
A. Requirements Attributes; Storage and Access  B. Storage and Access; Requirements Attributes  C. Level of Abstraction; Storage and Access  D. Requirements Attributes; Level of Abstraction

### Đáp án Batch J
- J1 **B The size and complexity of the change** — Organize BA Information (3.4.4.1) ngoài easy-to-find/no-conflict/no-duplication còn xét size & complexity của change. (A/C/D là yếu tố của task khác.)
- J2 **B Level of Abstraction** — cùng thông tin, khác mức chi tiết theo audience.
- J3 **A Storage and Access** — nơi lưu, format, cách stakeholder truy cập.
- J4 **A Requirements Attributes** — metadata VỀ requirement (source/owner/priority/status). (≠ Traceability = quan hệ giữa các req.)
- J5 **B Plan for Requirements Reuse** — giữ req (regulatory/contractual) để tái dùng về sau.
- J6 **B Plan Traceability Approach** — quyết mức truy vết theo complexity/risk + cost-benefit.
- J7 **A** — metadata fields = Requirements Attributes · repository tool = Storage and Access. *Cặp phân biệt kinh điển: Attributes = "ghi GÌ về req" · Storage&Access = "lưu Ở ĐÂU".*

## Batch K — Measure Solution Performance (8.1): 3 element + input/output (7 câu)

**K1.** Business Analyst A worked on implementing a new system. At deployment it performed well, but as transactions grew over six months the application slowed to a level end-users found unacceptable. A is asked to evaluate this performance. To do this, A needs to have:
A. Performance metrics of the solution  B. Approval to repair any defects found  C. Approval to prevent future defects  D. An assessment of the solution performance

**K2.** A newly deployed solution has no measures in place yet. Working from the business objectives, the BA determines which indicators will show whether the solution is performing well. This activity is:
A. Define Solution Performance Measures  B. Collect Performance Measures  C. Validate Performance Measures  D. Analyze Performance Measures

**K3.** The performance measures are already defined and agreed. The BA must now gather the actual data over a period, taking into account the volume, accuracy, and timing of that data. This activity is:
A. Define Solution Performance Measures  B. Collect Performance Measures  C. Validate Performance Measures  D. Assess Solution Limitations

**K4.** The BA has drafted a list of candidate measures and meets the stakeholders to confirm that these measures genuinely reflect the value they care about, before any data collection begins. This activity is:
A. Collect Performance Measures  B. Validate Performance Measures  C. Define Solution Performance Measures  D. Analyze Performance Measures

**K5.** Part of the solution's performance — end-user satisfaction with a new portal — cannot be expressed as a number and must be captured through opinions and perceptions. This illustrates that solution performance measures:
A. Must always be quantitative  B. May be quantitative or qualitative  C. Must be financial  D. Must always be a KPI

**K6.** The sponsor wants a single measure that shows how well the new solution meets the key business objective of reducing order-processing time. Such a measure is best described as a:
A. Key Performance Indicator  B. Requirements attribute  C. Business rule  D. Acceptance criterion

**K7.** Arrange the three activities of Measure Solution Performance in the order the BA carries them out:
A. Collect → Define → Validate  B. Define → Validate → Collect  C. Validate → Define → Collect  D. Define → Collect → Validate

**K8.** A BA is measuring the solution performance of a new system. What should the BA consider to avoid skewed results and an inaccurate conclusion?
A. Frequency  B. Volume  C. Currency  D. Timing

**K9.** The BA plans to base a performance conclusion on only a tiny handful of transactions. The main risk is that the sample is too:
A. Frequent  B. Small  C. Recent  D. Detailed

**K10.** To ensure the measurement reflects normal day-to-day operation rather than a one-off spike, the BA makes sure the data collected is:
A. Encrypted  B. Representative of normal operating conditions  C. Limited to the most recent day  D. Fully automated

**K11.** While analyzing the collected performance data, the BA considers the time period over which it was gathered to guard against anomalies and skewed trends. This consideration belongs to which task?
A. Measure Solution Performance  B. Analyze Performance Measures  C. Assess Solution Limitations  D. Recommend Actions

**K12.** Two different risks can distort a performance conclusion: (1) collecting too few data points, and (2) analyzing data from an unrepresentative time period. These are addressed respectively in:
A. Collect Performance Measures (8.1); Analyze Performance Measures (8.2)  B. Analyze Performance Measures (8.2); Collect Performance Measures (8.1)  C. Both within Measure Solution Performance (8.1)  D. Both within Analyze Performance Measures (8.2)

### Đáp án Batch K
- K1 **A Performance metrics of the solution** — muốn evaluate performance phải có metrics làm INPUT. B/C là approval (không phải điều kiện tiên quyết); D "assessment" là OUTPUT của chính việc đánh giá → không thể là cái "cần có" trước.
- K2 **A Define Solution Performance Measures** — chưa có chỉ số, xác định chỉ số từ business objectives.
- K3 **B Collect Performance Measures** — chỉ số đã chốt, đi thu số liệu thực (volume/accuracy/timing).
- K4 **B Validate Performance Measures** — chốt với stakeholder rằng chỉ số phản ánh đúng giá trị, TRƯỚC khi thu.
- K5 **B May be quantitative or qualitative** — performance measures có thể định lượng hoặc định tính (satisfaction = định tính).
- K6 **A Key Performance Indicator** — đo mức đạt một business objective.
- K7 **B Define → Validate → Collect** — thứ tự 3 element trong 8.1.4.
- K8 **B Volume** — khớp NGUYÊN VĂN BABOK: *"A sample size that is too small might skew the results and lead to inaccurate conclusions."* Volume = kích thước mẫu/lượng dữ liệu. ⚠️ *Nguồn gốc viết lộn giải thích B↔D; nhưng cụm "skewed results + inaccurate conclusion" là câu về SAMPLE SIZE → Volume. Timing (D) → "skewed trends" thuộc Analyze 8.2.*
- K9 **B Small** — mẫu quá nhỏ → không đại diện → kết luận sai.
- K10 **B Representative of normal operating conditions** — dữ liệu phải đại diện tình huống vận hành bình thường.
- K11 **B Analyze Performance Measures** — xét time period/anomalies/skewed trends là của 8.2 Analyze (không phải Measure).
- K12 **A** — (1) quá ít data point = Collect (8.1) · (2) time period bất thường = Analyze (8.2).

## Batch L — SMART business objectives (Define Future State 6.2): 7 câu

**L1.** A facilities management company has an ambitious plan of doubling the revenue of its office waste recycling service over the next 12 months. The BA plans to define the objectives and align them with the enterprise's vision, mission, and goals. Which element of a 'SMART' objective does this alignment refer to?
A. Relevant  B. Measurable  C. Specialized  D. Achievable

**L2.** The objective states that the revenue increase must be achieved "by the end of the current fiscal year." Setting this deadline addresses which SMART element?
A. Specific  B. Measurable  C. Achievable  D. Time-bounded

**L3.** The objective is written as "increase customer retention from 70% to 85%," so that progress can be tracked with a concrete figure. Which SMART element does this satisfy?
A. Measurable  B. Relevant  C. Achievable  D. Specific

**L4.** Before committing, leadership confirms that the target is realistic given the company's current staff, budget, and market conditions. Which SMART element is being tested?
A. Relevant  B. Achievable  C. Time-bounded  D. Measurable

**L5.** An early draft objective simply says "improve the business." The BA rewrites it to state exactly which service and outcome are targeted. The BA is strengthening which SMART element?
A. Specific  B. Measurable  C. Relevant  D. Time-bounded

**L6.** Which of the following is NOT one of the five SMART elements of a well-formed business objective?
A. Specific  B. Measurable  C. Specialized  D. Time-bounded

**L7.** A BA applies two separate checks to an objective: (1) whether it supports the enterprise's mission and is worth pursuing, and (2) whether it can realistically be accomplished with the available resources. These checks map respectively to:
A. Achievable; Relevant  B. Relevant; Achievable  C. Measurable; Time-bounded  D. Specific; Relevant

### Đáp án Batch L
- L1 **A Relevant** — align với vision/mission/goals = định nghĩa của Relevant. (Cue "doubling revenue" cũng gợi Measurable, nhưng stem nhấn ALIGNMENT → Relevant. C "Specialized" không phải SMART.)
- L2 **D Time-bounded** — có mốc thời gian ("by end of fiscal year").
- L3 **A Measurable** — con số theo dõi được (70%→85%).
- L4 **B Achievable** — khả thi với nguồn lực/điều kiện.
- L5 **A Specific** — nêu rõ dịch vụ & kết quả cụ thể (từ "improve the business" mơ hồ → cụ thể).
- L6 **C Specialized** — KHÔNG thuộc SMART (đúng là Specific). Bẫy kinh điển.
- L7 **B Relevant; Achievable** — (1) hỗ trợ mission/đáng làm = Relevant · (2) khả thi với nguồn lực = Achievable.

## Batch M — Verify Requirements: 9 đặc tính chất lượng (7.2.4.1) — 10 câu

**M1.** A stakeholder provides the requirement: "The system shall manage schedules." The project glossary does not define the verb "manage." The requirement needs revision because it is:
A. Not clear / understandable  B. Not atomic  C. Not testable  D. Not feasible

**M2.** A requirement reads: "The search results shall load quickly for the user." Which quality characteristic does this requirement most fail?
A. Testable  B. Concise  C. Consistent  D. Complete

**M3.** Requirement 12 requires every refund to be approved by a manager; Requirement 47 states refunds are fully automated with no human step. This set of requirements fails to be:
A. Atomic  B. Feasible  C. Consistent  D. Understandable

**M4.** A requirement is written in dense actuarial terminology; the business stakeholders reviewing it cannot follow it, although a data scientist could. It fails to be:
A. Unambiguous  B. Understandable  C. Complete  D. Testable

**M5.** A stakeholder insists the system "return any query result in zero milliseconds with 100% uptime, permanently" — which cannot be met within the agreed technology, budget, or schedule. The requirement fails to be:
A. Feasible  B. Concise  C. Prioritized  D. Atomic

**M6.** A requirement statement opens with three paragraphs recounting the project's history and the sponsor's background before stating what the system must do. It fails to be:
A. Complete  B. Concise  C. Atomic  D. Consistent

**M7.** A requirement reads: "The report shall be delivered to the user in a timely manner." In review, some readers take "timely" as within an hour, others as within a day. It fails to be:
A. Understandable  B. Unambiguous  C. Testable  D. Feasible

**M8.** A large requirements set is handed to the development team with no indication of relative importance or the order in which items should be built. It fails to be:
A. Prioritized  B. Complete  C. Consistent  D. Atomic

**M9.** A requirement omits the acceptance conditions and the data fields the design team needs before it can proceed with the work. It fails to be:
A. Concise  B. Complete  C. Testable  D. Understandable

**M10.** Requirement X = "The system shall handle orders." Requirement Y = "The system shall be fast." X and Y fail, respectively, to be:
A. Testable; Atomic  B. Atomic; Testable  C. Understandable; Complete  D. Consistent; Feasible

### Đáp án Batch M
- M1 **B Atomic** — "manage" gộp nhiều hành động (add/edit/delete schedule). ⚠️ Red herring A: "glossary không định nghĩa manage" mớm bạn chọn *not clear/understandable*, nhưng lỗi CỐT LÕI là gộp nhiều thứ = **Atomic**. (Stakeholder vẫn hiểu ý; vấn đề là phân rã được.)
- M2 **A Testable** — "quickly" không có mốc đo → không verify được. (≠ Concise/Complete.)
- M3 **C Consistent** — 2 req mâu thuẫn (manual approval vs fully automated).
- M4 **B Understandable** — jargon sai audience. Red herring A Unambiguous: đây KHÔNG phải nhiều nghĩa, mà là NGƯỜI ĐỌC không hiểu thuật ngữ.
- M5 **A Feasible** — bất khả thi trong risk/budget/schedule/tech.
- M6 **B Concise** — chứa nội dung thừa (history/background).
- M7 **B Unambiguous** — "timely" cho ≥2 cách hiểu. Red herring A/C: người đọc HIỂU từng nghĩa (nên không phải Understandable), và có thể đo NẾU chốt 1 nghĩa (vấn đề gốc là mơ hồ nhiều nghĩa).
- M8 **A Prioritized** — chưa rank theo importance/value.
- M9 **B Complete** — thiếu chi tiết (acceptance/data fields) để tiếp tục.
- M10 **B Atomic; Testable** — X "handle" gộp hành động (Atomic); Y "fast" không đo được (Testable).

**⚠️ Cặp cực dễ nhầm (M1/M2/M4/M7):**
- **Atomic** = gộp nhiều thứ trong 1 req ("manage/handle/process").
- **Testable** = không đo/verify được ("fast/quickly/user-friendly" thiếu số).
- **Unambiguous** = một từ cho ≥2 cách hiểu ("timely", "appropriate", "as needed").
- **Understandable** = jargon người đọc không hiểu (thuật ngữ chuyên ngành sai audience).
→ Phân biệt: **hiểu được nhưng gộp** = Atomic · **hiểu được nhưng nhiều nghĩa** = Unambiguous · **hiểu được nhưng không đo** = Testable · **không hiểu vì thuật ngữ** = Understandable.

---
*Batch A–E: tự soạn phong cách CBAP. Batch F–H: câu đã phân tích trong session (nguồn ExamPrince demo), đối chiếu BABOK v3 — đánh dấu câu ExamPrince gán key sai (H3). Batch I–L: tự generate phong cách CBAP, bám element/khái niệm của Task 8.4 / 3.4 / 8.1 / 6.2 BABOK v3 (I1, J1, K1, L1 là câu gốc user cung cấp). Batch M: 9 đặc tính chất lượng của Verify Requirements (§7.2.4.1), nguyên văn BABOK v3. Không phải đề chính thức IIBA.*
