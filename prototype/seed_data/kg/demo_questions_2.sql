-- More MCQs for the demo students' thin plan topics (11 Dec): 28 questions on 9 topics, so each has 5 or more.
-- Written by Codex through the CLI proxy from each topic's KG notes, every key re-worked in a Claude session. Not checked
-- by a person: the Arena's source line says so. Same shape as demo_questions.sql; safe to rerun (inserts skip rows already there).
-- Apply: docker exec -i plux-demoready-db-1 psql -U <user> -d <db> < demo_questions_2.sql, then restart the api.
BEGIN;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_ac_definition_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'ac_definition') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_ac_definition_1', 'question', 'derived', 'mcq', 'Let $u_t$ be the disturbance and $X_t$ a regressor in a time-series regression. Which population pattern establishes that the disturbance is serially correlated?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_ac_definition_1', ARRAY['$\operatorname{Cov}(u_t,u_{t-2})\ne 0$', '$\operatorname{Var}(u_t)\ne\operatorname{Var}(u_{t-2})$', '$\operatorname{Cov}(X_t,X_{t-2})\ne 0$', '$\operatorname{Cov}(u_t,X_t)\ne 0$'], 'A', 'A nonzero covariance between disturbances from different periods establishes serial correlation. A change in disturbance variance concerns heteroskedasticity.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_ac_definition_1', 'Identify the expression that relates two disturbances observed at different times.', 'Serial correlation is about the disturbance in one period moving with the disturbance in another period.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_ac_definition_1', 'ac_definition', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_ac_definition_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'ac_definition' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ac_definition') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'ac_definition') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ac_definition') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_ac_definition_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'ac_definition') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_ac_definition_2', 'question', 'derived', 'mcq', 'What does the partial autocorrelation at lag 3 measure for a stationary disturbance series?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_ac_definition_2', ARRAY['Correlation at lag 3 before adjusting for shorter lags', 'Correlation at lag 3 after adjusting for lags 1 and 2', 'Average correlation across lags 1 through 3', 'Correlation at lag 3 after adjusting only for lag 4'], 'B', 'Partial autocorrelation measures the relationship between observations three periods apart after removing the linear influence of the two intervening observations.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_ac_definition_2', 'Think about how the word partial changes the interpretation of an ordinary lag correlation.', 'Partial means the shorter lags in between are held fixed first.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_ac_definition_2', 'ac_definition', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_ac_definition_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'ac_definition' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ac_definition') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'ac_definition') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ac_definition') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_ac_definition_3', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'ac_definition') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_ac_definition_3', 'question', 'derived', 'mcq', 'A stationary disturbance has variance 24 and covariance −6 with the disturbance two periods earlier. What is its lag-2 autocorrelation?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_ac_definition_3', ARRAY['−4.00', '0.25', '−0.25', '−0.50'], 'C', 'Stationarity gives both disturbances variance 24, so their correlation is $-6/24=-0.25$.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_ac_definition_3', 'Divide the covariance by the product of the two disturbances'' standard deviations.', 'Under stationarity both variances are 24, so the denominator is 24.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_ac_definition_3', 'ac_definition', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_ac_definition_3', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'ac_definition' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ac_definition') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'ac_definition') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ac_definition') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_ac_definition_4', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'ac_definition') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_ac_definition_4', 'question', 'derived', 'mcq', 'A researcher suspects that quarterly regression disturbances are correlated four quarters apart, even though the lag-1 correlation looks small. Which test specification jointly checks for disturbance autocorrelation through lag 4?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_ac_definition_4', ARRAY['Test the slope on the original explanatory variable.', 'Test the lag-1 residual coefficient by itself.', 'Test for residual correlation with the fitted values.', 'Test residual lags 1 through 4 jointly, retaining the original regressors.'], 'D', 'A serial-correlation test through lag 4 uses an auxiliary regression with the original regressors and the first four residual lags. Its null hypothesis sets all four lag coefficients to zero.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_ac_definition_4', 'Choose a specification that can detect dependence beyond the first lag.', 'A joint test needs all four residual lags in the auxiliary regression.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_ac_definition_4', 'ac_definition', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_ac_definition_4', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'ac_definition' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ac_definition') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'ac_definition') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ac_definition') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_ai_ethics_societal_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'ai_ethics_societal') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_ai_ethics_societal_1', 'question', 'derived', 'mcq', 'What is the central issue in value alignment for an AI system?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_ai_ethics_societal_1', ARRAY['Making predictions consistent across training runs', 'Making the system pursue goals consistent with human intentions and values', 'Making confidence scores match observed accuracy', 'Making the system''s decision process easier to inspect'], 'B', 'Value alignment concerns whether the objectives the system pursues reflect what people intend and value. A system can optimise its given objective reliably while producing harmful outcomes.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_ai_ethics_societal_1', 'Focus on whether the system is trying to achieve an outcome people actually want.', 'Alignment asks whether the system''s goals match what people want, not how accurate it is.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_ai_ethics_societal_1', 'ai_ethics_societal', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_ai_ethics_societal_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'ai_ethics_societal' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ai_ethics_societal') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'ai_ethics_societal') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ai_ethics_societal') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_ai_ethics_societal_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'ai_ethics_societal') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_ai_ethics_societal_2', 'question', 'derived', 'mcq', 'An automated hiring system is trained on past shortlists that consistently excluded qualified applicants from one group. What most directly explains why the new system might continue that pattern?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_ai_ethics_societal_2', ARRAY['The system has too few computing resources.', 'The system''s recommendations are hard to explain.', 'The system processes sensitive personal information.', 'The system learns from biased historical labels.'], 'D', 'The past shortlisting decisions serve as biased labels. A model trained to reproduce them can learn and perpetuate the exclusion.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_ai_ethics_societal_2', 'Consider what the past shortlists teach the system to treat as a successful candidate.', 'A model copies whatever its training labels reward.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_ai_ethics_societal_2', 'ai_ethics_societal', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_ai_ethics_societal_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'ai_ethics_societal' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ai_ethics_societal') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'ai_ethics_societal') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ai_ethics_societal') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_ai_ethics_societal_3', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'ai_ethics_societal') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_ai_ethics_societal_3', 'question', 'derived', 'mcq', 'Which concern is most directly about accountability for an AI-assisted decision?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_ai_ethics_societal_3', ARRAY['Who must investigate and correct an erroneous denial?', 'How well does the training set represent applicants?', 'How long are applicants'' personal records stored?', 'How clearly can applicants read the explanation?'], 'A', 'Accountability requires clear ownership of decisions and a way to address errors. Assigning responsibility for investigating and correcting a denial meets that need.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_ai_ethics_societal_3', 'Look for the question that asks who is responsible when a decision causes harm.', 'Accountability means a named owner who answers for errors and fixes them.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_ai_ethics_societal_3', 'ai_ethics_societal', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_ai_ethics_societal_3', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'ai_ethics_societal' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ai_ethics_societal') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'ai_ethics_societal') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ai_ethics_societal') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_ai_ethics_societal_4', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'ai_ethics_societal') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_ai_ethics_societal_4', 'question', 'derived', 'mcq', 'A claims department automates routine checks. It creates as many data-analysis jobs as it eliminates clerical jobs, but the new jobs require skills the affected clerks lack. What workforce impact can still occur?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_ai_ethics_societal_4', ARRAY['A loss of routine jobs caused by biased training labels', 'A fall in total employment equal to the number of clerical jobs lost', 'Displacement of clerks who cannot move directly into the new roles', 'A shortage of clerks caused by increased demand for manual checks'], 'C', 'Clerks can lose their jobs even if the total number of jobs stays the same. Different skill requirements can make it difficult for them to move into the new roles.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_ai_ethics_societal_4', 'Consider whether the workers losing their jobs have the skills needed for the jobs being created.', 'Same total jobs does not mean the same people keep a job.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_ai_ethics_societal_4', 'ai_ethics_societal', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_ai_ethics_societal_4', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'ai_ethics_societal' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ai_ethics_societal') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'ai_ethics_societal') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ai_ethics_societal') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_availability_reversible_work_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_availability_reversible_work_1', 'question', 'derived', 'mcq', 'Hot flue gas enters a steam generator with a flow exergy rate above its value at the outlet. The exhaust still has positive flow exergy. Which quantity gives the exergy rate released by the gas in the generator?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_availability_reversible_work_1', ARRAY['The inlet exergy rate plus the outlet exergy rate', 'The inlet exergy rate minus the outlet exergy rate', 'The inlet exergy rate alone', 'The outlet exergy rate alone'], 'B', 'The gas releases exergy at a rate equal to the decrease in its flow exergy. The remaining exergy leaves with the exhaust.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_availability_reversible_work_1', 'Account for the exergy carried away by the gas after it passes through the generator.', 'Exergy in minus exergy out is what the gas gave up.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_availability_reversible_work_1', 'availability_reversible_work', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_availability_reversible_work_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'availability_reversible_work' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'availability_reversible_work') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_availability_reversible_work_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_availability_reversible_work_2', 'question', 'derived', 'mcq', 'A steam generator runs at steady state with no heat exchange with its surroundings and no shaft work. The hot gas enters with 180 kW of flow exergy and leaves with 45 kW, while the water and steam stream gains 100 kW of flow exergy. What is the exergy destruction rate?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_availability_reversible_work_2', ARRAY['80 kW', '55 kW', '35 kW', '135 kW'], 'C', 'The gas loses $180-45=135$ kW of exergy, of which the water and steam stream gains 100 kW. The remaining 35 kW is destroyed.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_availability_reversible_work_2', 'Compare the decrease in the hot stream''s exergy with the increase in the cold stream''s exergy.', 'Gas loses 180 - 45 kW; the water gains 100 kW of that.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_availability_reversible_work_2', 'availability_reversible_work', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_availability_reversible_work_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'availability_reversible_work' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'availability_reversible_work') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_availability_reversible_work_3', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_availability_reversible_work_3', 'question', 'derived', 'mcq', 'At a stream''s inlet, its specific enthalpy is 230 kJ/kg above the dead-state value and its specific entropy is 0.40 kJ/(kg K) above the dead-state value. If the surroundings are at 300 K, what is the specific flow exergy, neglecting chemical, kinetic and potential contributions?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_availability_reversible_work_3', ARRAY['350 kJ/kg', '230 kJ/kg', '120 kJ/kg', '110 kJ/kg'], 'D', 'The specific flow exergy is $(h-h_0)-T_0(s-s_0)$, which gives $230-300(0.40)=110$ kJ/kg.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_availability_reversible_work_3', 'Use the ambient temperature to express the entropy difference in the same units as the enthalpy difference.', 'Flow exergy is (h - h0) - T0(s - s0).') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_availability_reversible_work_3', 'availability_reversible_work', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_availability_reversible_work_3', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'availability_reversible_work' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'availability_reversible_work') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_income_divergence_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'income_divergence') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_income_divergence_1', 'question', 'derived', 'mcq', 'High-skill households initially earn more on average than low-skill households. Which pattern of earnings growth would widen the absolute gap between the two groups?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_income_divergence_1', ARRAY['Average earnings rise by the same amount for both groups.', 'Average earnings rise more for low-skill households.', 'Average earnings rise more for high-skill households.', 'Average earnings stay unchanged for both groups.'], 'C', 'If high-skill households already earn more on average, a larger increase in their average earnings widens the absolute gap.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_income_divergence_1', 'Track how the difference between the two groups'' average earnings changes.', 'The absolute gap is a difference, so compare the two increases.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_income_divergence_1', 'income_divergence', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_income_divergence_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'income_divergence' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'income_divergence') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'income_divergence') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'income_divergence') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_income_divergence_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'income_divergence') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_income_divergence_2', 'question', 'derived', 'mcq', 'Two regions'' real incomes per person rise from 60 to 72 units and from 30 to 39 units, respectively. What happens to the absolute gap and the ratio of higher to lower income?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_income_divergence_2', ARRAY['Both increase.', 'Both decrease.', 'The gap decreases and the ratio increases.', 'The gap increases and the ratio decreases.'], 'D', 'The gap rises from $60-30=30$ to $72-39=33$. The ratio falls from $60/30=2$ to $72/39$, which is about 1.85.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_income_divergence_2', 'Use subtraction for the absolute gap and division for the income ratio.', 'Gap: 72 - 39 versus 60 - 30. Ratio: 72/39 versus 60/30.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_income_divergence_2', 'income_divergence', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_income_divergence_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'income_divergence' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'income_divergence') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'income_divergence') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'income_divergence') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_income_divergence_3', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'income_divergence') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_income_divergence_3', 'question', 'derived', 'mcq', 'Firms move routine services from a high-wage economy to a lower-wage economy. Holding other influences constant, what effect on labour demand would most directly produce different income trends for workers doing those services?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_income_divergence_3', ARRAY['Demand falls in the origin economy and rises in the destination economy.', 'Demand rises in the origin economy and falls in the destination economy.', 'Demand rises in both economies by the same amount.', 'Demand falls in both economies by the same amount.'], 'A', 'Moving the work reduces demand for workers performing it in the origin economy and raises demand for comparable workers in the destination economy. The same shift can therefore put opposite pressures on their earnings.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_income_divergence_3', 'Follow where the jobs are performed before and after the move.', 'Jobs leave one economy and arrive in the other.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_income_divergence_3', 'income_divergence', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_income_divergence_3', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'income_divergence' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'income_divergence') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'income_divergence') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'income_divergence') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_income_divergence_4', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'income_divergence') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_income_divergence_4', 'question', 'derived', 'mcq', 'A region''s total real income rises from 1,000 to 1,350 units. A group that initially receives 600 units ends up receiving 920 units. About what percentage of the total income gain goes to this group?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_income_divergence_4', ARRAY['60%', '91%', '68%', '32%'], 'B', 'The group gains $920-600=320$ units and the region gains $1{,}350-1{,}000=350$ units. The group''s share of the gain is $320/350$, or about 91%.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_income_divergence_4', 'Compare the group''s change in income with the change in total income.', 'Group gain is 920 - 600; total gain is 1,350 - 1,000.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_income_divergence_4', 'income_divergence', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_income_divergence_4', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'income_divergence' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'income_divergence') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'income_divergence') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'income_divergence') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_iron_carbon_phase_diagram_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'iron_carbon_phase_diagram') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_iron_carbon_phase_diagram_1', 'question', 'derived', 'mcq', 'For a steel with 0.77 wt% carbon cooled slowly from the austenite region, which equilibrium reaction occurs at the eutectoid temperature?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_iron_carbon_phase_diagram_1', ARRAY['Austenite forms ferrite and cementite.', 'Austenite forms ferrite and liquid.', 'Liquid forms austenite and cementite.', 'Liquid and delta ferrite form austenite.'], 'A', 'The eutectoid reaction decomposes solid austenite into ferrite and cementite. During slow cooling, these phases form the lamellar microstructure called pearlite.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_iron_carbon_phase_diagram_1', 'A eutectoid reaction starts with a single solid phase and produces two solid phases.', 'At 727 C and 0.77 wt% C one solid turns into two solids.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_iron_carbon_phase_diagram_1', 'iron_carbon_phase_diagram', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_iron_carbon_phase_diagram_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'iron_carbon_phase_diagram' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'iron_carbon_phase_diagram') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'iron_carbon_phase_diagram') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'iron_carbon_phase_diagram') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_iron_carbon_phase_diagram_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'iron_carbon_phase_diagram') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_iron_carbon_phase_diagram_2', 'question', 'derived', 'mcq', 'Among ferrite and austenite, which can dissolve more carbon near the eutectoid temperature?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_iron_carbon_phase_diagram_2', ARRAY['Ferrite', 'Austenite', 'Both dissolve the same amount.', 'Neither dissolves carbon.'], 'B', 'Near the eutectoid temperature, austenite can hold substantially more dissolved carbon than ferrite because their crystal structures differ.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_iron_carbon_phase_diagram_2', 'Recall which iron phase can accommodate more carbon in its interstitial sites.', 'Austenite is FCC and ferrite is BCC; FCC has bigger interstitial holes.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_iron_carbon_phase_diagram_2', 'iron_carbon_phase_diagram', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_iron_carbon_phase_diagram_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'iron_carbon_phase_diagram' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'iron_carbon_phase_diagram') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'iron_carbon_phase_diagram') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'iron_carbon_phase_diagram') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_iron_carbon_phase_diagram_3', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'iron_carbon_phase_diagram') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_iron_carbon_phase_diagram_3', 'question', 'derived', 'mcq', 'A steel containing 1.10 wt% carbon is cooled slowly from the single-phase austenite region. Which phase precipitates from austenite before the steel reaches the eutectoid temperature?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_iron_carbon_phase_diagram_3', ARRAY['Alpha ferrite', 'Delta ferrite', 'Cementite', 'Liquid'], 'C', 'This steel has more carbon than the eutectoid composition of 0.77 wt%, so cementite precipitates before the remaining austenite transforms at the eutectoid temperature.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_iron_carbon_phase_diagram_3', 'Compare the steel''s carbon content with the eutectoid composition and consider which phase can take up the excess carbon.', 'Above 0.77 wt% C the steel is hypereutectoid.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_iron_carbon_phase_diagram_3', 'iron_carbon_phase_diagram', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_iron_carbon_phase_diagram_3', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'iron_carbon_phase_diagram' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'iron_carbon_phase_diagram') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'iron_carbon_phase_diagram') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'iron_carbon_phase_diagram') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_lever_rule_phase_fractions_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lever_rule_phase_fractions') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_lever_rule_phase_fractions_1', 'question', 'derived', 'mcq', 'At a fixed temperature, an alloy in a two-phase field has an overall composition very close to the alpha end of its tie line. What does the lever rule imply?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_lever_rule_phase_fractions_1', ARRAY['The alpha phase makes up nearly all the alloy.', 'The beta phase makes up nearly all the alloy.', 'Both phases make up nearly equal amounts.', 'The phase fractions remain fixed throughout the field.'], 'A', 'The alpha fraction uses the distance from the overall composition to the beta endpoint. Near the alpha endpoint, that distance is almost the full tie-line length.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_lever_rule_phase_fractions_1', 'Think about how much beta is needed to shift the overall composition slightly away from the alpha endpoint.', 'Fraction of alpha = (C_beta - C0) / (C_beta - C_alpha).') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_lever_rule_phase_fractions_1', 'lever_rule_phase_fractions', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_lever_rule_phase_fractions_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lever_rule_phase_fractions' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lever_rule_phase_fractions') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lever_rule_phase_fractions') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lever_rule_phase_fractions') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_lever_rule_phase_fractions_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lever_rule_phase_fractions') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_lever_rule_phase_fractions_2', 'question', 'derived', 'mcq', 'An alloy is 75% alpha and 25% beta by mass. At equilibrium, alpha contains 12 wt% solute and beta contains 60 wt% solute. What is the alloy''s overall solute content?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_lever_rule_phase_fractions_2', ARRAY['18 wt%', '36 wt%', '24 wt%', '48 wt%'], 'C', 'The overall composition is the mass-weighted average, $0.75(12)+0.25(60)=24$ wt%.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_lever_rule_phase_fractions_2', 'Apply a solute mass balance using each phase''s share of the alloy mass.', 'C0 = 0.75 x 12 + 0.25 x 60.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_lever_rule_phase_fractions_2', 'lever_rule_phase_fractions', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_lever_rule_phase_fractions_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lever_rule_phase_fractions' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lever_rule_phase_fractions') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lever_rule_phase_fractions') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lever_rule_phase_fractions') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_lp_formulation_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_lp_formulation_1', 'question', 'derived', 'mcq', 'A shop schedules x units of one job and y units of another. One unit of the first job takes 0.5 hours, and one unit of the second takes 20 minutes. If the shop has at most 8 hours available, which constraint expresses the time limit using minutes?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_lp_formulation_1', ARRAY['$30x+20y\leq 8$', '$0.5x+20y\leq 480$', '$20x+30y\leq 480$', '$30x+20y\leq 480$'], 'D', 'A unit of the first job uses 30 minutes, a unit of the second uses 20 minutes, and 8 hours equals 480 minutes. The total time used must be at most 480 minutes.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_lp_formulation_1', 'Convert both the time per job and the available time to minutes.', '0.5 hours is 30 minutes and 8 hours is 480 minutes.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_lp_formulation_1', 'lp_formulation', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_lp_formulation_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lp_formulation' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lp_formulation') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_lp_formulation_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_lp_formulation_2', 'question', 'derived', 'mcq', 'In a staffing model, x and y are the numbers of workers assigned to two shifts. Which restriction enforces the requirement that workers be assigned in whole numbers?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_lp_formulation_2', ARRAY['Require x and y to be nonnegative integers.', 'Require x and y to be nonnegative real numbers.', 'Require the total x + y to be a nonnegative integer.', 'Require the objective value to be a nonnegative integer.'], 'A', 'Each shift''s worker count must take a whole-number value. An integer total alone still permits fractional counts in the individual shifts.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_lp_formulation_2', 'Check whether the restriction rules out a fractional count on either shift.', 'Fractional workers are allowed unless each variable is forced to be whole.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_lp_formulation_2', 'lp_formulation', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_lp_formulation_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lp_formulation' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lp_formulation') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_lp_formulation_3', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_lp_formulation_3', 'question', 'derived', 'mcq', 'A distribution plan ships x pallets to one depot and y pallets to another. The second depot must receive at least twice as many pallets as the first. Which constraint enforces this?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_lp_formulation_3', ARRAY['$y\leq 2x$', '$y\geq 2x$', '$y=2x$', '$x\geq 2y$'], 'B', 'The second depot needs a minimum of $2x$ pallets. The inequality allows both that minimum and larger shipments.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_lp_formulation_3', 'Determine which depot has a lower bound and express that bound in terms of the other depot''s shipment.', 'At least twice as many means y is bounded below by 2x.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_lp_formulation_3', 'lp_formulation', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_lp_formulation_3', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lp_formulation' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lp_formulation') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_lp_standard_form_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_lp_standard_form_1', 'question', 'derived', 'mcq', 'In an LP reformulation, s is the nonnegative slack for a machine-hour limit. What does s = 0 mean at a feasible plan?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_lp_standard_form_1', ARRAY['No machine hours are used.', 'The plan exceeds the available machine hours.', 'The plan uses exactly the available machine hours.', 'The plan leaves some machine hours unused.'], 'C', 'Slack is available machine time minus used machine time. A zero difference means the capacity constraint holds with equality.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_lp_standard_form_1', 'Interpret slack as the gap between capacity and usage.', 'Slack = capacity minus what the plan uses.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_lp_standard_form_1', 'lp_standard_form', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_lp_standard_form_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lp_standard_form' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lp_standard_form') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_lp_standard_form_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_lp_standard_form_2', 'question', 'derived', 'mcq', 'A capacity constraint $3x+2y\leq42$ is written as $3x+2y+s=42$ with $s\geq0$. What is the slack at $x=8$ and $y=5$?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_lp_standard_form_2', ARRAY['34', '18', '10', '8'], 'D', 'The plan uses $3(8)+2(5)=34$ units of capacity, leaving $42-34=8$ units of slack.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_lp_standard_form_2', 'Substitute the proposed plan into the equality and solve for s.', 'Usage is 3 x 8 + 2 x 5; subtract it from 42.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_lp_standard_form_2', 'lp_standard_form', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_lp_standard_form_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lp_standard_form' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lp_standard_form') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_lp_standard_form_3', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_lp_standard_form_3', 'question', 'derived', 'mcq', 'An LP with nonnegative variables already requires x + y = 20. Which row preserves exactly this requirement when writing the constraints as equalities, if any introduced variable s is nonnegative?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_lp_standard_form_3', ARRAY['$x+y=20$', '$x+y+s=20$', '$x+y-s=20$', '$x+y+s=0$'], 'A', 'The original row is already an equality. Adding or subtracting a new nonnegative variable would allow totals below or above 20, respectively.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_lp_standard_form_3', 'Check whether each row would allow any feasible total other than 20.', 'An equality row needs no slack or surplus variable.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_lp_standard_form_3', 'lp_standard_form', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_lp_standard_form_3', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lp_standard_form' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lp_standard_form') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_phase_rule_gibbs_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'phase_rule_gibbs') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_phase_rule_gibbs_1', 'question', 'derived', 'mcq', 'An alloy has two grains of the same crystal structure and equilibrium composition, but the grains have different orientations. How do these grains enter the phase count?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_phase_rule_gibbs_1', ARRAY['They count as two phases because their orientations differ.', 'They count as one phase because their structure and composition agree.', 'They count as two phases because a boundary separates them.', 'They count as one phase only if their grain sizes agree.'], 'B', 'The grains are differently oriented regions of the same phase. Grain boundaries and grain sizes do not determine the phase count.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_phase_rule_gibbs_1', 'Distinguish a change in crystal orientation from a change in crystal structure.', 'A phase is set by structure and composition, not by orientation.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_phase_rule_gibbs_1', 'phase_rule_gibbs', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_phase_rule_gibbs_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'phase_rule_gibbs' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'phase_rule_gibbs') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'phase_rule_gibbs') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'phase_rule_gibbs') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo2_phase_rule_gibbs_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'phase_rule_gibbs') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo2_phase_rule_gibbs_2', 'question', 'derived', 'mcq', 'A three-component alloy contains two phases in equilibrium. If both temperature and pressure may vary, how many independent intensive variables can be specified without changing the phase count?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo2_phase_rule_gibbs_2', ARRAY['1', '2', '4', '3'], 'D', 'The full phase rule is $F=C-P+2$. With three components and two phases, $F=3-2+2=3$.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo2_phase_rule_gibbs_2', 'Use the phase rule for a system in which pressure is free to vary.', 'F = C - P + 2 with C = 3 and P = 2.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo2_phase_rule_gibbs_2', 'phase_rule_gibbs', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo2_phase_rule_gibbs_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'phase_rule_gibbs' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'phase_rule_gibbs') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'phase_rule_gibbs') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'phase_rule_gibbs') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
COMMIT;
