-- Hand-written MCQs for the demo students' plan topics that had no questions (10 Dec).
-- 2 per topic, written in a Claude session, answers worked by hand. Not checked by a person: the Arena's source
-- line says so (Made by AI ... not checked by a person). Safe to rerun: every insert skips rows already there.
-- Apply: docker exec -i plux-demoready-db-1 psql -U <user> -d <db> < demo_questions.sql, then restart the api.
BEGIN;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_availability_reversible_work_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_availability_reversible_work_1', 'question', 'derived', 'mcq', 'Availability (exergy) is the most useful work a system can give as it comes to equilibrium with what?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_availability_reversible_work_1', ARRAY['Absolute zero', 'A reservoir at the system''s own temperature', 'The dead state: the surroundings at T0 and p0', 'The critical point of the working fluid'], 'C', 'Exergy is measured against the dead state, where the system is at the temperature and pressure of its surroundings.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_availability_reversible_work_1', 'Think about what the system finally settles into.', 'Work stops once the system matches its surroundings.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_availability_reversible_work_1', 'availability_reversible_work', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_availability_reversible_work_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'availability_reversible_work' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'availability_reversible_work') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_availability_reversible_work_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_availability_reversible_work_2', 'question', 'derived', 'mcq', '1000 kJ of heat comes from a reservoir at 600 K and the surroundings are at 300 K. What is the most work you can get from it?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_availability_reversible_work_2', ARRAY['1000 kJ', '333 kJ', '500 kJ', '250 kJ'], 'C', 'W_max = Q(1 - T0/T) = 1000 x (1 - 300/600) = 500 kJ.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_availability_reversible_work_2', 'The best you can do is a reversible engine to the surroundings.', 'Use W = Q(1 - T0/T).') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_availability_reversible_work_2', 'availability_reversible_work', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_availability_reversible_work_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'availability_reversible_work' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'availability_reversible_work') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'availability_reversible_work') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_carnot_cycle_efficiency_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'carnot_cycle_efficiency') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_carnot_cycle_efficiency_1', 'question', 'derived', 'mcq', 'A Carnot engine works between 800 K and 300 K. What is its efficiency?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_carnot_cycle_efficiency_1', ARRAY['37.5%', '50%', '72.7%', '62.5%'], 'D', 'Efficiency = 1 - Tc/Th = 1 - 300/800 = 0.625.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_carnot_cycle_efficiency_1', 'Carnot efficiency depends only on the two temperatures.', 'Use 1 - Tc/Th with kelvin.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_carnot_cycle_efficiency_1', 'carnot_cycle_efficiency', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_carnot_cycle_efficiency_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'carnot_cycle_efficiency' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'carnot_cycle_efficiency') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'carnot_cycle_efficiency') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'carnot_cycle_efficiency') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_carnot_cycle_efficiency_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'carnot_cycle_efficiency') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_carnot_cycle_efficiency_2', 'question', 'derived', 'mcq', 'A Carnot engine takes 1200 kJ from a source at 900 K and rejects heat to a sink at 300 K. How much heat does it reject?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_carnot_cycle_efficiency_2', ARRAY['800 kJ', '400 kJ', '600 kJ', '300 kJ'], 'B', 'For a Carnot engine Qc/Qh = Tc/Th, so Qc = 1200 x 300/900 = 400 kJ.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_carnot_cycle_efficiency_2', 'Heat ratios follow temperature ratios here.', 'Qc/Qh = Tc/Th.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_carnot_cycle_efficiency_2', 'carnot_cycle_efficiency', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_carnot_cycle_efficiency_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'carnot_cycle_efficiency' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'carnot_cycle_efficiency') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'carnot_cycle_efficiency') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'carnot_cycle_efficiency') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_carnot_corollaries_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'carnot_corollaries') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_carnot_corollaries_1', 'question', 'derived', 'mcq', 'Two reversible engines work between the same two reservoirs. How do their efficiencies compare?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_carnot_corollaries_1', ARRAY['The one with more work output is more efficient', 'The one using an ideal gas is more efficient', 'It depends on the working fluid', 'They are equal'], 'D', 'A Carnot corollary: every reversible engine between the same two reservoirs has the same efficiency.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_carnot_corollaries_1', 'What could make one reversible engine beat another?', 'Efficiency of a reversible engine depends only on the reservoir temperatures.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_carnot_corollaries_1', 'carnot_corollaries', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_carnot_corollaries_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'carnot_corollaries' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'carnot_corollaries') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'carnot_corollaries') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'carnot_corollaries') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_carnot_corollaries_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'carnot_corollaries') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_carnot_corollaries_2', 'question', 'derived', 'mcq', 'An irreversible engine and a reversible engine work between the same two reservoirs. Which is true?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_carnot_corollaries_2', ARRAY['They have equal efficiency', 'The irreversible one has the higher efficiency', 'The irreversible one has the lower efficiency', 'They cannot be compared'], 'C', 'No engine beats a reversible one between the same reservoirs, and irreversibility loses some work.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_carnot_corollaries_2', 'Irreversibility always costs something.', 'Compare with the Carnot limit.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_carnot_corollaries_2', 'carnot_corollaries', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_carnot_corollaries_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'carnot_corollaries' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'carnot_corollaries') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'carnot_corollaries') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'carnot_corollaries') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_alloy_steel_alloying_elements_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'alloy_steel_alloying_elements') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_alloy_steel_alloying_elements_1', 'question', 'derived', 'mcq', 'Which element is mainly added to steel to make it stainless?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_alloy_steel_alloying_elements_1', ARRAY['Carbon', 'Sulphur', 'Chromium', 'Lead'], 'C', 'About 11% or more chromium forms a thin protective oxide film, which is what makes steel stainless.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_alloy_steel_alloying_elements_1', 'Think of the metal that forms a protective oxide.', 'Stainless steels have at least about 11% of it.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_alloy_steel_alloying_elements_1', 'alloy_steel_alloying_elements', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_alloy_steel_alloying_elements_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'alloy_steel_alloying_elements' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'alloy_steel_alloying_elements') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'alloy_steel_alloying_elements') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'alloy_steel_alloying_elements') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_alloy_steel_alloying_elements_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'alloy_steel_alloying_elements') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_alloy_steel_alloying_elements_2', 'question', 'derived', 'mcq', 'Which alloying element most improves the toughness of steel at low temperatures?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_alloy_steel_alloying_elements_2', ARRAY['Phosphorus', 'Sulphur', 'Nickel', 'Lead'], 'C', 'Nickel keeps steel tough at low temperature; phosphorus and sulphur make it more brittle.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_alloy_steel_alloying_elements_2', 'Two of the options are known impurities that embrittle steel.', 'Cryogenic steels are rich in it.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_alloy_steel_alloying_elements_2', 'alloy_steel_alloying_elements', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_alloy_steel_alloying_elements_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'alloy_steel_alloying_elements' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'alloy_steel_alloying_elements') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'alloy_steel_alloying_elements') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'alloy_steel_alloying_elements') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_dalton_partial_pressure_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'dalton_partial_pressure') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_dalton_partial_pressure_1', 'question', 'derived', 'mcq', 'A gas mixture at 200 kPa has an oxygen mole fraction of 0.25. What is the partial pressure of oxygen?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_dalton_partial_pressure_1', ARRAY['25 kPa', '50 kPa', '150 kPa', '200 kPa'], 'B', 'Partial pressure = mole fraction x total pressure = 0.25 x 200 = 50 kPa.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_dalton_partial_pressure_1', 'Each gas carries its share of the total pressure.', 'p_i = y_i x p.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_dalton_partial_pressure_1', 'dalton_partial_pressure', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_dalton_partial_pressure_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'dalton_partial_pressure' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'dalton_partial_pressure') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'dalton_partial_pressure') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'dalton_partial_pressure') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_dalton_partial_pressure_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'dalton_partial_pressure') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_dalton_partial_pressure_2', 'question', 'derived', 'mcq', 'Dalton''s law says the total pressure of an ideal-gas mixture equals what?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_dalton_partial_pressure_2', ARRAY['The sum of the pressures each gas would exert alone at the mixture''s temperature and volume', 'The pressure of the heaviest gas', 'The average of the component pressures', 'The sum of pressures with each gas at its own temperature'], 'A', 'Each component behaves as if it filled the volume alone at the mixture temperature; the pressures add.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_dalton_partial_pressure_2', 'Imagine each gas in the whole volume on its own.', 'Same T and V for every component.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_dalton_partial_pressure_2', 'dalton_partial_pressure', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_dalton_partial_pressure_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'dalton_partial_pressure' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'dalton_partial_pressure') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'dalton_partial_pressure') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'dalton_partial_pressure') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_first_law_closed_energy_balance_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'first_law_closed_energy_balance') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_first_law_closed_energy_balance_1', 'question', 'derived', 'mcq', 'A closed system gets 50 kJ of heat and does 20 kJ of work. What is the change in its internal energy?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_first_law_closed_energy_balance_1', ARRAY['70 kJ', '30 kJ', '-30 kJ', '20 kJ'], 'B', 'First law for a closed system: dU = Q - W = 50 - 20 = 30 kJ.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_first_law_closed_energy_balance_1', 'Heat in adds energy, work out removes it.', 'dU = Q - W.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_first_law_closed_energy_balance_1', 'first_law_closed_energy_balance', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_first_law_closed_energy_balance_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'first_law_closed_energy_balance' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'first_law_closed_energy_balance') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'first_law_closed_energy_balance') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'first_law_closed_energy_balance') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_first_law_closed_energy_balance_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'first_law_closed_energy_balance') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_first_law_closed_energy_balance_2', 'question', 'derived', 'mcq', 'A closed system goes through a complete cycle. What does the first law tell you?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_first_law_closed_energy_balance_2', ARRAY['Net heat is zero', 'Net work is zero', 'Net heat in equals net work out', 'Internal energy rises every cycle'], 'C', 'Over a cycle the system returns to its start, so dU = 0 and the net heat equals the net work.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_first_law_closed_energy_balance_2', 'Where does a cycle end?', 'Internal energy is a property, so it returns to its start value.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_first_law_closed_energy_balance_2', 'first_law_closed_energy_balance', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_first_law_closed_energy_balance_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'first_law_closed_energy_balance' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'first_law_closed_energy_balance') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'first_law_closed_energy_balance') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'first_law_closed_energy_balance') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_cast_iron_graphite_forms_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'cast_iron_graphite_forms') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_cast_iron_graphite_forms_1', 'question', 'derived', 'mcq', 'In which cast iron is the graphite present as flakes?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_cast_iron_graphite_forms_1', ARRAY['Ductile (spheroidal graphite) iron', 'White cast iron', 'Malleable iron', 'Grey cast iron'], 'D', 'Grey iron has flake graphite, which gives its grey fracture surface and good damping.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_cast_iron_graphite_forms_1', 'The name comes from the colour of the fracture.', 'White iron has no free graphite at all.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_cast_iron_graphite_forms_1', 'cast_iron_graphite_forms', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_cast_iron_graphite_forms_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'cast_iron_graphite_forms' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'cast_iron_graphite_forms') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'cast_iron_graphite_forms') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'cast_iron_graphite_forms') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_cast_iron_graphite_forms_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'cast_iron_graphite_forms') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_cast_iron_graphite_forms_2', 'question', 'derived', 'mcq', 'What graphite form does ductile iron have, and what is added to get it?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_cast_iron_graphite_forms_2', ARRAY['Spheroids, by adding magnesium or cerium', 'Flakes, by adding sulphur', 'Rosettes, by adding silicon', 'None: the carbon stays as cementite'], 'A', 'Magnesium or cerium in the melt makes graphite grow as spheroids, which is why it is also called SG iron.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_cast_iron_graphite_forms_2', 'Its other name is SG iron.', 'A small treatment addition changes how graphite grows.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_cast_iron_graphite_forms_2', 'cast_iron_graphite_forms', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_cast_iron_graphite_forms_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'cast_iron_graphite_forms' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'cast_iron_graphite_forms') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'cast_iron_graphite_forms') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'cast_iron_graphite_forms') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_enthalpy_definition_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'enthalpy_definition') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_enthalpy_definition_1', 'question', 'derived', 'mcq', 'How is enthalpy H defined?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_enthalpy_definition_1', ARRAY['H = U - pV', 'H = U + TS', 'H = U + pV', 'H = pV - U'], 'C', 'Enthalpy is internal energy plus flow work: H = U + pV.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_enthalpy_definition_1', 'It adds a pressure-volume term to internal energy.', 'Think of flow work.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_enthalpy_definition_1', 'enthalpy_definition', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_enthalpy_definition_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'enthalpy_definition' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'enthalpy_definition') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'enthalpy_definition') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'enthalpy_definition') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_enthalpy_definition_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'enthalpy_definition') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_enthalpy_definition_2', 'question', 'derived', 'mcq', 'Heat is added to a gas at constant pressure with no other work. Which property changes by exactly that heat?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_enthalpy_definition_2', ARRAY['Enthalpy', 'Internal energy', 'Entropy', 'Volume'], 'A', 'At constant pressure Q = dU + p dV = dH.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_enthalpy_definition_2', 'Constant volume would give internal energy.', 'Write Q = dU + p dV and group the terms.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_enthalpy_definition_2', 'enthalpy_definition', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_enthalpy_definition_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'enthalpy_definition' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'enthalpy_definition') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'enthalpy_definition') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'enthalpy_definition') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_coring_segregation_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'coring_segregation') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_coring_segregation_1', 'question', 'derived', 'mcq', 'What causes coring in a cast alloy?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_coring_segregation_1', ARRAY['Slow cooling at equilibrium', 'Too much carbon in the melt', 'Cold working after casting', 'Fast, non-equilibrium cooling, so composition changes from the centre of each grain to its edge'], 'D', 'With fast cooling, diffusion cannot even out the composition, so each grain is layered from centre to edge.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_coring_segregation_1', 'Equilibrium needs time for diffusion.', 'Think about what fast cooling denies.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_coring_segregation_1', 'coring_segregation', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_coring_segregation_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'coring_segregation' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'coring_segregation') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'coring_segregation') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'coring_segregation') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_coring_segregation_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'coring_segregation') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_coring_segregation_2', 'question', 'derived', 'mcq', 'How is coring usually removed?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_coring_segregation_2', ARRAY['Quenching in water', 'Cold rolling', 'Shot peening', 'A homogenising anneal: holding at high temperature, below the solidus'], 'D', 'Holding hot for a long time lets atoms diffuse and even out the composition.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_coring_segregation_2', 'You need diffusion to undo it.', 'Heat, held for a long time, below melting.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_coring_segregation_2', 'coring_segregation', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_coring_segregation_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'coring_segregation' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'coring_segregation') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'coring_segregation') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'coring_segregation') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_elementary_row_operations_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'elementary_row_operations') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_elementary_row_operations_1', 'question', 'derived', 'mcq', 'Which of these is NOT an elementary row operation?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_elementary_row_operations_1', ARRAY['Multiply a row by zero', 'Swap two rows', 'Multiply a row by a non-zero number', 'Add a multiple of one row to another'], 'A', 'Row operations must be reversible; multiplying by zero destroys a row and cannot be undone.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_elementary_row_operations_1', 'Every row operation can be undone.', 'Which one loses information?') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_elementary_row_operations_1', 'elementary_row_operations', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_elementary_row_operations_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'elementary_row_operations' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'elementary_row_operations') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'elementary_row_operations') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'elementary_row_operations') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_elementary_row_operations_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'elementary_row_operations') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_elementary_row_operations_2', 'question', 'derived', 'mcq', 'Swapping two rows of a square matrix does what to its determinant?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_elementary_row_operations_2', ARRAY['Leaves it unchanged', 'Flips its sign', 'Doubles it', 'Makes it zero'], 'B', 'A row swap multiplies the determinant by -1.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_elementary_row_operations_2', 'Try it on a 2 x 2 matrix.', 'ad - bc versus cb - da.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_elementary_row_operations_2', 'elementary_row_operations', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_elementary_row_operations_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'elementary_row_operations' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'elementary_row_operations') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'elementary_row_operations') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'elementary_row_operations') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_matrix_rank_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'matrix_rank') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_matrix_rank_1', 'question', 'derived', 'mcq', 'What is the rank of the matrix [[1, 2], [2, 4]]?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_matrix_rank_1', ARRAY['2', '0', '4', '1'], 'D', 'The second row is twice the first, so only one row is independent.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_matrix_rank_1', 'Look for a row that is a multiple of another.', 'Rank counts independent rows.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_matrix_rank_1', 'matrix_rank', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_matrix_rank_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'matrix_rank' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'matrix_rank') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'matrix_rank') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'matrix_rank') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_matrix_rank_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'matrix_rank') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_matrix_rank_2', 'question', 'derived', 'mcq', 'A 3 x 3 matrix has rank 3. What follows?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_matrix_rank_2', ARRAY['Its determinant is zero', 'It is invertible, with a non-zero determinant', 'It has a zero row', 'Its rows are linearly dependent'], 'B', 'Full rank means the rows are independent, so the determinant is non-zero and the matrix is invertible.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_matrix_rank_2', 'Full rank for a square matrix means a lot.', 'Link rank, independence and the determinant.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_matrix_rank_2', 'matrix_rank', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_matrix_rank_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'matrix_rank' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'matrix_rank') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'matrix_rank') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'matrix_rank') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_multiple_integrals_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'multiple_integrals') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_multiple_integrals_1', 'question', 'derived', 'mcq', 'Evaluate the double integral of xy with y from 0 to 2 and x from 0 to 1.', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_multiple_integrals_1', ARRAY['2', '1/2', '1', '4'], 'C', 'Inner: the integral of xy dy from 0 to 2 is 2x. Outer: the integral of 2x dx from 0 to 1 is 1.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_multiple_integrals_1', 'Do the inner integral first, treating x as a constant.', 'Inner gives 2x.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_multiple_integrals_1', 'multiple_integrals', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_multiple_integrals_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'multiple_integrals' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'multiple_integrals') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'multiple_integrals') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'multiple_integrals') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_multiple_integrals_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'multiple_integrals') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_multiple_integrals_2', 'question', 'derived', 'mcq', 'In polar coordinates, what does the area element dA become?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_multiple_integrals_2', ARRAY['r dr d(theta)', 'dr d(theta)', 'r^2 dr d(theta)', 'dr d(theta) / r'], 'A', 'The Jacobian of x = r cos(theta), y = r sin(theta) is r, so dA = r dr d(theta).') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_multiple_integrals_2', 'A small polar patch gets wider further out.', 'Its sides are dr and r d(theta).') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_multiple_integrals_2', 'multiple_integrals', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_multiple_integrals_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'multiple_integrals' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'multiple_integrals') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'multiple_integrals') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'multiple_integrals') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_centroids_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'centroids') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_centroids_1', 'question', 'derived', 'mcq', 'How far above its base is the centroid of a triangle?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_centroids_1', ARRAY['Half of its height', 'One third of its height', 'Two thirds of its height', 'One quarter of its height'], 'B', 'The centroid sits where the medians meet, at h/3 from the base.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_centroids_1', 'More of the area sits near the base.', 'The medians meet two thirds of the way from each vertex.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_centroids_1', 'centroids', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_centroids_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'centroids' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'centroids') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'centroids') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'centroids') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_centroids_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'centroids') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_centroids_2', 'question', 'derived', 'mcq', 'A uniform semicircular area has radius r. How far is its centroid from the diameter?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_centroids_2', ARRAY['r / 2', '4r / (3 pi)', '2r / pi', '3r / 8'], 'B', 'The standard result is y = 4r/(3 pi), about 0.424r. (2r/pi is for a semicircular wire, 3r/8 for a solid hemisphere.)') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_centroids_2', 'It is a standard result; two of the others belong to a wire and a hemisphere.', 'It is a bit less than half the radius.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_centroids_2', 'centroids', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_centroids_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'centroids' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'centroids') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'centroids') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'centroids') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_area_moment_of_inertia_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'area_moment_of_inertia') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_area_moment_of_inertia_1', 'question', 'derived', 'mcq', 'What is the second moment of area of a b x h rectangle about its centroidal axis parallel to b?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_area_moment_of_inertia_1', ARRAY['b h^3 / 12', 'b^3 h / 12', 'b h^3 / 3', 'b h^2 / 6'], 'A', 'I = b h^3 / 12 about the centroid; b h^3 / 3 is about the base, and b h^2 / 6 is the section modulus.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_area_moment_of_inertia_1', 'The dimension across the axis is cubed.', 'Centroidal, not about the base.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_area_moment_of_inertia_1', 'area_moment_of_inertia', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_area_moment_of_inertia_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'area_moment_of_inertia' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'area_moment_of_inertia') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'area_moment_of_inertia') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'area_moment_of_inertia') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_area_moment_of_inertia_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'area_moment_of_inertia') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_area_moment_of_inertia_2', 'question', 'derived', 'mcq', 'You move the axis a distance d from the centroidal axis. What does the parallel axis theorem give?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_area_moment_of_inertia_2', ARRAY['I = Ic - A d^2', 'I = Ic + A d', 'I = A d^2', 'I = Ic + A d^2'], 'D', 'Moving away from the centroid always adds A d^2.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_area_moment_of_inertia_2', 'The centroidal axis gives the smallest value.', 'The added term has units of length to the fourth.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_area_moment_of_inertia_2', 'area_moment_of_inertia', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_area_moment_of_inertia_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'area_moment_of_inertia' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'area_moment_of_inertia') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'area_moment_of_inertia') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'area_moment_of_inertia') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_c_bitwise_operators_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'c_bitwise_operators') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_c_bitwise_operators_1', 'question', 'derived', 'mcq', 'In C, what is the value of 6 & 3?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_c_bitwise_operators_1', ARRAY['2', '7', '5', '1'], 'A', '6 is 110 and 3 is 011 in binary; AND keeps only the shared bit, 010, which is 2.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_c_bitwise_operators_1', 'Write both numbers in binary.', 'AND keeps a bit only where both have it.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_c_bitwise_operators_1', 'c_bitwise_operators', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_c_bitwise_operators_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'c_bitwise_operators' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'c_bitwise_operators') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'c_bitwise_operators') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'c_bitwise_operators') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_c_bitwise_operators_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'c_bitwise_operators') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_c_bitwise_operators_2', 'question', 'derived', 'mcq', 'In C, what is the value of 1 << 4?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_c_bitwise_operators_2', ARRAY['16', '4', '8', '5'], 'A', 'Shifting left by 4 multiplies by 2^4, so 1 << 4 is 16.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_c_bitwise_operators_2', 'Each left shift doubles the number.', 'Shift 4 times.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_c_bitwise_operators_2', 'c_bitwise_operators', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_c_bitwise_operators_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'c_bitwise_operators' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'c_bitwise_operators') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'c_bitwise_operators') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'c_bitwise_operators') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_c_pointer_basics_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'c_pointer_basics') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_c_pointer_basics_1', 'question', 'derived', 'mcq', 'int x = 5; int *p = &x; *p = 9; What is x now?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_c_pointer_basics_1', ARRAY['5', 'The address of p', '9', 'It does not compile'], 'C', 'p points at x, so writing through *p changes x to 9.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_c_pointer_basics_1', 'What does p point to?', '*p is x itself.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_c_pointer_basics_1', 'c_pointer_basics', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_c_pointer_basics_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'c_pointer_basics' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'c_pointer_basics') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'c_pointer_basics') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'c_pointer_basics') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_c_pointer_basics_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'c_pointer_basics') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_c_pointer_basics_2', 'question', 'derived', 'mcq', 'In C, what does the & operator give when you put it before a variable?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_c_pointer_basics_2', ARRAY['Its memory address', 'Its value', 'Its value ANDed with zero', 'Its size in bytes'], 'A', '&x is the address of x, which is what a pointer stores.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_c_pointer_basics_2', 'It is what you store in a pointer.', 'Unary &, not binary &.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_c_pointer_basics_2', 'c_pointer_basics', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_c_pointer_basics_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'c_pointer_basics' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'c_pointer_basics') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'c_pointer_basics') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'c_pointer_basics') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_linear_systems_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'linear_systems') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_linear_systems_1', 'question', 'derived', 'mcq', 'Solve x + y = 5 and x - y = 1.', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_linear_systems_1', ARRAY['x = 2, y = 3', 'x = 4, y = 1', 'x = 5, y = 0', 'x = 3, y = 2'], 'D', 'Adding the equations gives 2x = 6, so x = 3 and y = 2.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_linear_systems_1', 'Try adding the two equations.', '2x = 6.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_linear_systems_1', 'linear_systems', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_linear_systems_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'linear_systems' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'linear_systems') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'linear_systems') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'linear_systems') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_linear_systems_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'linear_systems') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_linear_systems_2', 'question', 'derived', 'mcq', 'A square system Ax = b has det(A) not equal to 0. How many solutions does it have?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_linear_systems_2', ARRAY['None', 'Exactly one', 'Infinitely many', 'Two'], 'B', 'A non-zero determinant means A is invertible, so x = A^-1 b is the only solution.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_linear_systems_2', 'What does a non-zero determinant say about A?', 'An invertible A gives a unique x.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_linear_systems_2', 'linear_systems', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_linear_systems_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'linear_systems' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'linear_systems') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'linear_systems') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'linear_systems') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_lagrange_multipliers_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lagrange_multipliers') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_lagrange_multipliers_1', 'question', 'derived', 'mcq', 'Maximise f = xy subject to x + y = 10. What is the maximum value?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_lagrange_multipliers_1', ARRAY['25', '10', '50', '20'], 'A', 'y = lambda and x = lambda from the gradients, so x = y = 5 and f = 25.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_lagrange_multipliers_1', 'By symmetry, guess x = y.', 'grad f = lambda grad g gives y = lambda and x = lambda.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_lagrange_multipliers_1', 'lagrange_multipliers', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_lagrange_multipliers_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lagrange_multipliers' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lagrange_multipliers') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lagrange_multipliers') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lagrange_multipliers') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_lagrange_multipliers_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lagrange_multipliers') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_lagrange_multipliers_2', 'question', 'derived', 'mcq', 'At a constrained optimum found with Lagrange multipliers, what is true of the gradients?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_lagrange_multipliers_2', ARRAY['grad f is perpendicular to grad g', 'grad f is parallel to grad g: grad f = lambda grad g', 'Both gradients are zero', 'grad f = grad g + lambda'], 'B', 'At the optimum the level curve of f touches the constraint curve, so their normals line up.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_lagrange_multipliers_2', 'Picture a level curve just touching the constraint.', 'Tangent curves share a normal direction.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_lagrange_multipliers_2', 'lagrange_multipliers', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_lagrange_multipliers_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lagrange_multipliers' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lagrange_multipliers') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lagrange_multipliers') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lagrange_multipliers') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_gini_inequality_measure_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'gini_inequality_measure') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_gini_inequality_measure_1', 'question', 'derived', 'mcq', 'What does a Gini coefficient of 0 mean?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_gini_inequality_measure_1', ARRAY['Perfect inequality', 'Perfect equality', 'Average inequality', 'Not enough data'], 'B', 'Gini 0 means everyone has the same income; 1 means one person has everything.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_gini_inequality_measure_1', 'Where would the Lorenz curve be?', 'Zero gap from the line of equality.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_gini_inequality_measure_1', 'gini_inequality_measure', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_gini_inequality_measure_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'gini_inequality_measure' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'gini_inequality_measure') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'gini_inequality_measure') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'gini_inequality_measure') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_gini_inequality_measure_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'gini_inequality_measure') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_gini_inequality_measure_2', 'question', 'derived', 'mcq', 'The Gini coefficient is the area between the Lorenz curve and the line of equality, divided by what?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_gini_inequality_measure_2', ARRAY['The whole area under the line of equality', 'The area under the Lorenz curve', 'Total income', 'The population'], 'A', 'Gini = A / (A + B): the gap area over the whole triangle under the line of equality.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_gini_inequality_measure_2', 'It is a ratio of two areas on the same chart.', 'The largest possible gap is the whole triangle.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_gini_inequality_measure_2', 'gini_inequality_measure', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_gini_inequality_measure_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'gini_inequality_measure' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'gini_inequality_measure') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'gini_inequality_measure') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'gini_inequality_measure') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_supply_curve_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'supply_curve') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_supply_curve_1', 'question', 'derived', 'mcq', 'The price of a good rises, other things equal. What happens to the quantity supplied?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_supply_curve_1', ARRAY['It falls', 'It stays the same', 'It rises', 'The supply curve shifts left'], 'C', 'A price change is a movement along the upward-sloping supply curve, so quantity supplied rises.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_supply_curve_1', 'A price change moves you along the curve.', 'The supply curve slopes upward.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_supply_curve_1', 'supply_curve', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_supply_curve_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'supply_curve' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'supply_curve') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'supply_curve') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'supply_curve') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_supply_curve_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'supply_curve') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_supply_curve_2', 'question', 'derived', 'mcq', 'Input costs fall. What happens to the supply curve?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_supply_curve_2', ARRAY['It shifts left', 'It shifts right', 'You move along it', 'Nothing'], 'B', 'Cheaper inputs make production more profitable at every price, so supply shifts right.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_supply_curve_2', 'This is not a change in the good''s own price.', 'More is supplied at every price.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_supply_curve_2', 'supply_curve', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_supply_curve_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'supply_curve' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'supply_curve') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'supply_curve') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'supply_curve') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_market_equilibrium_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'market_equilibrium') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_market_equilibrium_1', 'question', 'derived', 'mcq', 'Demand is Qd = 100 - 2P and supply is Qs = 20 + 2P. What is the equilibrium price?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_market_equilibrium_1', ARRAY['40', '30', '20', '10'], 'C', 'Set 100 - 2P = 20 + 2P, so 4P = 80 and P = 20 (Q = 60).') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_market_equilibrium_1', 'Equilibrium is where the two quantities are equal.', 'Set Qd = Qs.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_market_equilibrium_1', 'market_equilibrium', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_market_equilibrium_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'market_equilibrium' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'market_equilibrium') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'market_equilibrium') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'market_equilibrium') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_market_equilibrium_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'market_equilibrium') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_market_equilibrium_2', 'question', 'derived', 'mcq', 'A price is set above the equilibrium price. What results?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_market_equilibrium_2', ARRAY['A surplus: quantity supplied exceeds quantity demanded', 'A shortage', 'The market stays in equilibrium', 'Demand rises to match'], 'A', 'Above equilibrium, sellers offer more than buyers want, so there is excess supply.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_market_equilibrium_2', 'Which side wants more at a high price?', 'Compare Qs and Qd above equilibrium.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_market_equilibrium_2', 'market_equilibrium', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_market_equilibrium_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'market_equilibrium' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'market_equilibrium') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'market_equilibrium') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'market_equilibrium') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_solow_model_steady_state_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'solow_model_steady_state') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_solow_model_steady_state_1', 'question', 'derived', 'mcq', 'In the Solow model, where is the steady state?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_solow_model_steady_state_1', ARRAY['Where output is at its maximum', 'Where saving is zero', 'Where investment per worker equals break-even investment: s f(k) = (n + delta) k', 'Where population stops growing'], 'C', 'At steady state, new investment just covers depreciation and population growth, so capital per worker stops changing.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_solow_model_steady_state_1', 'Capital per worker stops changing there.', 'Investment in, minus what is needed to keep k constant.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_solow_model_steady_state_1', 'solow_model_steady_state', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_solow_model_steady_state_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'solow_model_steady_state' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'solow_model_steady_state') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'solow_model_steady_state') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'solow_model_steady_state') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_solow_model_steady_state_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'solow_model_steady_state') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_solow_model_steady_state_2', 'question', 'derived', 'mcq', 'In the Solow model, what is the long-run effect of a higher saving rate on the growth rate of output per worker?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_solow_model_steady_state_2', ARRAY['It raises the growth rate for ever', 'It lowers the growth rate for ever', 'It makes output fall', 'None: it raises the level, not the long-run growth rate'], 'D', 'A higher s moves the economy to a higher steady state; long-run growth still comes only from technology.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_solow_model_steady_state_2', 'Think of steady state versus the path to it.', 'Only technology drives long-run growth in Solow.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_solow_model_steady_state_2', 'solow_model_steady_state', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_solow_model_steady_state_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'solow_model_steady_state' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'solow_model_steady_state') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'solow_model_steady_state') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'solow_model_steady_state') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_agent_types_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'agent_types') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_agent_types_1', 'question', 'derived', 'mcq', 'What does a simple reflex agent base its action on?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_agent_types_1', ARRAY['The full history of percepts', 'A utility function over future states', 'A learned model of its goals', 'Only the current percept'], 'D', 'Simple reflex agents use condition-action rules on what they sense right now.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_agent_types_1', 'It has no memory.', 'If this percept, then that action.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_agent_types_1', 'agent_types', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_agent_types_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'agent_types' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'agent_types') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'agent_types') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'agent_types') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_agent_types_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'agent_types') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_agent_types_2', 'question', 'derived', 'mcq', 'Which kind of agent chooses actions to get the best expected outcome, scored by a utility function?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_agent_types_2', ARRAY['A simple reflex agent', 'A utility-based agent', 'A model-based reflex agent', 'A table-driven agent'], 'B', 'Utility-based agents rank outcomes by utility and pick the action with the highest expected utility.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_agent_types_2', 'The answer is in the question.', 'It compares how good outcomes are.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_agent_types_2', 'agent_types', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_agent_types_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'agent_types' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'agent_types') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'agent_types') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'agent_types') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_lp_formulation_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_lp_formulation_1', 'question', 'derived', 'mcq', 'A factory makes chairs (profit 30 each) and tables (profit 50 each), x chairs and y tables. What is the objective?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_lp_formulation_1', ARRAY['Minimise 30x + 50y', 'Maximise 30x + 50y', 'Maximise x + y', 'Maximise 50x + 30y'], 'B', 'Total profit is 30 per chair times x plus 50 per table times y, and we want it as large as possible.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_lp_formulation_1', 'Profit per item times how many.', 'Match each profit to its variable.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_lp_formulation_1', 'lp_formulation', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_lp_formulation_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lp_formulation' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lp_formulation') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_lp_formulation_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_lp_formulation_2', 'question', 'derived', 'mcq', 'In an LP formulation, what do the non-negativity constraints say?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_lp_formulation_2', ARRAY['The decision variables cannot be negative: x >= 0, y >= 0', 'The objective must be positive', 'Every constraint must be an equality', 'Profits cannot be negative'], 'A', 'You cannot make a negative number of items, so each decision variable is at least 0.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_lp_formulation_2', 'Can you make -3 chairs?', 'They apply to the decision variables.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_lp_formulation_2', 'lp_formulation', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_lp_formulation_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lp_formulation' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lp_formulation') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_formulation') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_lp_standard_form_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_lp_standard_form_1', 'question', 'derived', 'mcq', 'To turn x + 2y <= 8 into an equality for standard form, what do you add?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_lp_standard_form_1', ARRAY['A surplus variable, subtracted', 'An artificial variable only', 'Nothing: multiply by -1', 'A slack variable s >= 0, giving x + 2y + s = 8'], 'D', 'A slack variable takes up the unused room in a <= constraint.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_lp_standard_form_1', 'The left side may fall short of 8.', 'Add what makes up the gap.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_lp_standard_form_1', 'lp_standard_form', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_lp_standard_form_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lp_standard_form' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lp_standard_form') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_lp_standard_form_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_lp_standard_form_2', 'question', 'derived', 'mcq', 'How do you turn "minimise z" into a maximisation?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_lp_standard_form_2', ARRAY['Maximise z', 'Maximise 1/z', 'Minimise -z', 'Maximise -z'], 'D', 'The smallest z is where -z is largest, so minimising z is the same as maximising -z.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_lp_standard_form_2', 'Flip the sign.', 'min z = -max(-z).') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_lp_standard_form_2', 'lp_standard_form', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_lp_standard_form_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'lp_standard_form' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'lp_standard_form') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'lp_standard_form') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_binomial_theorem_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'binomial_theorem') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_binomial_theorem_1', 'question', 'derived', 'mcq', 'What is the coefficient of x^2 in (1 + x)^5?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_binomial_theorem_1', ARRAY['5', '20', '25', '10'], 'D', 'The x^k coefficient is C(5, k); C(5, 2) = 10.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_binomial_theorem_1', 'Use binomial coefficients.', 'C(5, 2) = 5 x 4 / 2.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_binomial_theorem_1', 'binomial_theorem', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_binomial_theorem_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'binomial_theorem' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'binomial_theorem') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'binomial_theorem') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'binomial_theorem') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_binomial_theorem_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'binomial_theorem') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_binomial_theorem_2', 'question', 'derived', 'mcq', 'How many terms are there in the expansion of (a + b)^8?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_binomial_theorem_2', ARRAY['8', '16', '9', '10'], 'C', '(a + b)^n has n + 1 terms, from a^n down to b^n.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_binomial_theorem_2', 'Count the powers of b from 0 up.', 'n + 1 terms.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_binomial_theorem_2', 'binomial_theorem', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_binomial_theorem_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'binomial_theorem' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'binomial_theorem') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'binomial_theorem') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'binomial_theorem') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_primal_dual_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'primal_dual') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_primal_dual_1', 'question', 'derived', 'mcq', 'A primal LP is a maximisation with m constraints. What does its dual look like?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_primal_dual_1', ARRAY['A minimisation with m variables', 'A maximisation with m variables', 'A minimisation with m constraints', 'The same problem'], 'A', 'Each primal constraint gives one dual variable, and max becomes min.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_primal_dual_1', 'Each constraint gets a price.', 'Constraints become variables.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_primal_dual_1', 'primal_dual', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_primal_dual_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'primal_dual' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'primal_dual') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'primal_dual') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'primal_dual') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_primal_dual_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'primal_dual') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_primal_dual_2', 'question', 'derived', 'mcq', 'Weak duality: for a max primal and its min dual, how does any feasible primal objective value compare with any feasible dual value?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_primal_dual_2', ARRAY['It is greater than or equal', 'They are always equal', 'It is less than or equal', 'There is no relation'], 'C', 'Every feasible dual value bounds the primal from above, so primal value <= dual value.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_primal_dual_2', 'The dual gives a bound on the primal.', 'They meet only at the optimum.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_primal_dual_2', 'primal_dual', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_primal_dual_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'primal_dual' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'primal_dual') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'primal_dual') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'primal_dual') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_ai_ml_dl_ds_relations_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'ai_ml_dl_ds_relations') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_ai_ml_dl_ds_relations_1', 'question', 'derived', 'mcq', 'How do AI, machine learning and deep learning relate?', 1, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_ai_ml_dl_ds_relations_1', ARRAY['AI is part of machine learning', 'Deep learning is part of machine learning, which is part of AI', 'They are the same thing', 'Machine learning is part of deep learning'], 'B', 'AI is the broad field; machine learning is AI that learns from data; deep learning is machine learning with deep neural networks.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_ai_ml_dl_ds_relations_1', 'Picture nested circles.', 'Which is the most specific?') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_ai_ml_dl_ds_relations_1', 'ai_ml_dl_ds_relations', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_ai_ml_dl_ds_relations_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'ai_ml_dl_ds_relations' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ai_ml_dl_ds_relations') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'ai_ml_dl_ds_relations') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ai_ml_dl_ds_relations') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_ai_ml_dl_ds_relations_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'ai_ml_dl_ds_relations') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_ai_ml_dl_ds_relations_2', 'question', 'derived', 'mcq', 'Which best describes data science?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_ai_ml_dl_ds_relations_2', ARRAY['A type of neural network', 'Getting insight from data with statistics, programming and domain knowledge; it overlaps machine learning', 'Another name for deep learning', 'A branch of robotics'], 'B', 'Data science is about drawing conclusions from data; it uses machine learning but is not a subset of AI.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_ai_ml_dl_ds_relations_2', 'It is about data more than about intelligence.', 'It overlaps the others rather than sitting inside them.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_ai_ml_dl_ds_relations_2', 'ai_ml_dl_ds_relations', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_ai_ml_dl_ds_relations_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'ai_ml_dl_ds_relations' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ai_ml_dl_ds_relations') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'ai_ml_dl_ds_relations') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'ai_ml_dl_ds_relations') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_c_while_do_while_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'c_while_do_while') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_c_while_do_while_1', 'question', 'derived', 'mcq', 'int i = 5; do { i++; } while (i < 5); What is i after the loop?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_c_while_do_while_1', ARRAY['5', '6', '4', 'The loop never ends'], 'B', 'A do-while runs its body once before checking, so i becomes 6, then 6 < 5 is false.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_c_while_do_while_1', 'When is the condition checked?', 'The body runs at least once.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_c_while_do_while_1', 'c_while_do_while', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_c_while_do_while_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'c_while_do_while' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'c_while_do_while') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'c_while_do_while') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'c_while_do_while') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_c_while_do_while_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'c_while_do_while') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_c_while_do_while_2', 'question', 'derived', 'mcq', 'int i = 5; while (i < 5) { i++; } What is i after the loop?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_c_while_do_while_2', ARRAY['6', '4', '0', '5'], 'D', 'A while loop checks first; 5 < 5 is false, so the body never runs.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_c_while_do_while_2', 'When is the condition checked?', 'The body may run zero times.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_c_while_do_while_2', 'c_while_do_while', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_c_while_do_while_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'c_while_do_while' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'c_while_do_while') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'c_while_do_while') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'c_while_do_while') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_connectives_truth_tables_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'connectives_truth_tables') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_connectives_truth_tables_1', 'question', 'derived', 'mcq', 'When is p -> q false?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_connectives_truth_tables_1', ARRAY['Only when p is false', 'Only when p is true and q is false', 'When both are false', 'When both are true'], 'B', 'An implication only fails when a true premise leads to a false conclusion.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_connectives_truth_tables_1', 'A promise is broken only one way.', 'True premise, false conclusion.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_connectives_truth_tables_1', 'connectives_truth_tables', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_connectives_truth_tables_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'connectives_truth_tables' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'connectives_truth_tables') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'connectives_truth_tables') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'connectives_truth_tables') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_connectives_truth_tables_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'connectives_truth_tables') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_connectives_truth_tables_2', 'question', 'derived', 'mcq', 'Which is logically equivalent to not (p and q)?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_connectives_truth_tables_2', ARRAY['(not p) and (not q)', 'p or q', '(not p) or (not q)', '(not p) and q'], 'C', 'De Morgan''s law: the negation of an AND is the OR of the negations.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_connectives_truth_tables_2', 'This is one of De Morgan''s laws.', 'Negate each part and flip AND to OR.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_connectives_truth_tables_2', 'connectives_truth_tables', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_connectives_truth_tables_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'connectives_truth_tables' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'connectives_truth_tables') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'connectives_truth_tables') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'connectives_truth_tables') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_continuity_one_var_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'continuity_one_var') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_continuity_one_var_1', 'question', 'derived', 'mcq', 'f(x) = (x^2 - 1)/(x - 1) for x not equal to 1. What value of f(1) makes f continuous at x = 1?', 3, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_continuity_one_var_1', ARRAY['1', '2', '0', 'No value works'], 'B', 'For x not 1, f(x) = x + 1, so the limit at 1 is 2; setting f(1) = 2 makes f continuous.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_continuity_one_var_1', 'Factor the top.', 'x^2 - 1 = (x - 1)(x + 1).') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_continuity_one_var_1', 'continuity_one_var', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_continuity_one_var_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'continuity_one_var' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'continuity_one_var') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'continuity_one_var') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'continuity_one_var') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_continuity_one_var_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'continuity_one_var') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_continuity_one_var_2', 'question', 'derived', 'mcq', 'Which of these functions is continuous at x = 0?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_continuity_one_var_2', ARRAY['f(x) = 1/x', 'f(x) = floor(x)', 'f(x) = sign(x)', 'f(x) = |x|'], 'D', '|x| has a corner at 0 but no jump; 1/x is undefined there, and floor and sign both jump at 0.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_continuity_one_var_2', 'Look for a jump or a gap at 0.', 'Continuous needs no jump and no hole.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_continuity_one_var_2', 'continuity_one_var', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_continuity_one_var_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'continuity_one_var' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'continuity_one_var') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'continuity_one_var') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'continuity_one_var') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_limits_two_var_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'limits_two_var') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_limits_two_var_1', 'question', 'derived', 'mcq', 'Does the limit of xy/(x^2 + y^2) exist as (x, y) goes to (0, 0)?', 4, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_limits_two_var_1', ARRAY['Yes, it is 0', 'Yes, it is 1/2', 'No: along y = mx it equals m/(1 + m^2), which depends on m', 'Yes, it is 1'], 'C', 'Along y = mx the value is m/(1 + m^2): 0 along the x-axis but 1/2 along y = x, so there is no single limit.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_limits_two_var_1', 'Try approaching along different straight lines.', 'Put y = mx.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_limits_two_var_1', 'limits_two_var', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_limits_two_var_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'limits_two_var' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'limits_two_var') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'limits_two_var') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'limits_two_var') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_probability_axioms_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'probability_axioms') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_probability_axioms_1', 'question', 'derived', 'mcq', 'P(A) = 0.5, P(B) = 0.4 and P(A and B) = 0.2. What is P(A or B)?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_probability_axioms_1', ARRAY['0.9', '0.7', '0.5', '0.2'], 'B', 'P(A or B) = P(A) + P(B) - P(A and B) = 0.5 + 0.4 - 0.2 = 0.7.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_probability_axioms_1', 'Adding the two counts the overlap twice.', 'Use inclusion-exclusion.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_probability_axioms_1', 'probability_axioms', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_probability_axioms_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'probability_axioms' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'probability_axioms') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'probability_axioms') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'probability_axioms') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_sum_product_rules_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'sum_product_rules') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_sum_product_rules_1', 'question', 'derived', 'mcq', 'A menu has 3 starters and 4 mains. In how many ways can you pick one starter and one main?', 1, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_sum_product_rules_1', ARRAY['12', '7', '24', '81'], 'A', 'One choice of each, made together: the product rule gives 3 x 4 = 12.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_sum_product_rules_1', 'You are making two choices, one after the other.', 'Multiply when choices are made together.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_sum_product_rules_1', 'sum_product_rules', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_sum_product_rules_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'sum_product_rules' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'sum_product_rules') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'sum_product_rules') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'sum_product_rules') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_sum_product_rules_2', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'sum_product_rules') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_sum_product_rules_2', 'question', 'derived', 'mcq', 'You pick one book: one of 5 novels or one of 3 biographies. How many choices do you have?', 1, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_sum_product_rules_2', ARRAY['15', '5', '2', '8'], 'D', 'It is one choice from either group, so the sum rule gives 5 + 3 = 8.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_sum_product_rules_2', 'Is this one choice or two?', 'Add when it is one choice from separate groups.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_sum_product_rules_2', 'sum_product_rules', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_sum_product_rules_2', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'sum_product_rules' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'sum_product_rules') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'sum_product_rules') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'sum_product_rules') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_sum_product_rules_3', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'sum_product_rules') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_sum_product_rules_3', 'question', 'derived', 'mcq', 'How many 3-digit PINs can be made from the digits 0 to 9 if digits may repeat?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_sum_product_rules_3', ARRAY['720', '1000', '999', '30'], 'B', 'Each of the 3 places has 10 options: 10 x 10 x 10 = 1000. (720 is with no repeats.)') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_sum_product_rules_3', 'How many options for each place?', 'Product rule over three places.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_sum_product_rules_3', 'sum_product_rules', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_sum_product_rules_3', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'sum_product_rules' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'sum_product_rules') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'sum_product_rules') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'sum_product_rules') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_sum_product_rules_4', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'sum_product_rules') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_sum_product_rules_4', 'question', 'derived', 'mcq', 'A shirt comes in 4 colours and 3 sizes, with or without a logo. How many different shirts are there?', 2, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_sum_product_rules_4', ARRAY['9', '24', '12', '14'], 'B', 'Three independent choices: 4 x 3 x 2 = 24.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_sum_product_rules_4', 'With or without a logo is a choice too.', 'Multiply all three counts.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_sum_product_rules_4', 'sum_product_rules', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_sum_product_rules_4', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'sum_product_rules' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'sum_product_rules') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'sum_product_rules') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'sum_product_rules') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
INSERT INTO kg_nodes (id, kind, origin, graph) SELECT 'demo_free_body_diagrams_1', 'question', 'internal', (SELECT graph FROM kg_nodes WHERE id = 'free_body_diagrams') ON CONFLICT DO NOTHING;
INSERT INTO kg_questions (id, kind, source, format, question_text, difficulty, trust, needs_figure) VALUES ('demo_free_body_diagrams_1', 'question', 'derived', 'mcq', 'A 10 kg block rests on a level floor. What is the normal reaction from the floor? Take g = 9.81 m/s^2.', 1, 'machine-checked', false) ON CONFLICT DO NOTHING;
INSERT INTO kg_answers (question_id, options, answer, solution) VALUES ('demo_free_body_diagrams_1', ARRAY['10 N', '98.1 N', '9.81 N', '0 N'], 'B', 'The block is at rest, so the normal reaction balances its weight: N = mg = 10 x 9.81 = 98.1 N.') ON CONFLICT DO NOTHING;
INSERT INTO kg_hints (question_id, nudge, step) VALUES ('demo_free_body_diagrams_1', 'Draw the two forces on the block.', 'At rest, the forces balance.') ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) VALUES ('demo_free_body_diagrams_1', 'free_body_diagrams', 'tests', 1) ON CONFLICT DO NOTHING;
INSERT INTO kg_edges (src, dst, type, w) SELECT 'demo_free_body_diagrams_1', x.id, 'derived_from', NULL FROM (
  (SELECT n.id, 0 AS pick FROM kg_edges e JOIN kg_nodes n ON n.id = e.src AND n.kind = 'note'
    WHERE e.dst = 'free_body_diagrams' AND e.type = 'covers' AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'free_body_diagrams') OR n.graph = 'common'))
  UNION ALL
  (SELECT nn.id, 1 FROM kg_notes nn JOIN documents d ON d.id = nn.document_id JOIN kg_nodes n ON n.id = nn.id
    WHERE d.course_code = (SELECT course_id FROM kg_skills WHERE id = 'free_body_diagrams') AND (n.graph = (SELECT graph FROM kg_nodes WHERE id = 'free_body_diagrams') OR n.graph = 'common'))
) x ORDER BY x.pick, x.id LIMIT 1 ON CONFLICT DO NOTHING;
COMMIT;
