const fetch = globalThis.fetch;

const BASE_URL = 'http://localhost:54321/rest/v1';
const ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub24iLCJleHAiOjE5ODM4MTI5OTZ9.CRXP1A7WOeoJeXxjNni43kdQwgnWNReilDMblYTn_I0';

const headers = {
  'apikey': ANON_KEY,
  'Authorization': `Bearer ${ANON_KEY}`,
  'Content-Type': 'application/json',
  'Prefer': 'return=representation'
};

async function get(url) {
  const res = await fetch(`${BASE_URL}${url}`, { headers });
  if (!res.ok) throw new Error(`GET ${url}: ${res.status} ${await res.text()}`);
  return res.json();
}

async function post(url, body) {
  const res = await fetch(`${BASE_URL}${url}`, {
    method: 'POST',
    headers,
    body: JSON.stringify(body)
  });
  if (!res.ok) throw new Error(`POST ${url}: ${res.status} ${await res.text()}`);
  return res.json();
}

async function patch(url, body) {
  const res = await fetch(`${BASE_URL}${url}`, {
    method: 'PATCH',
    headers,
    body: JSON.stringify(body)
  });
  if (!res.ok) throw new Error(`PATCH ${url}: ${res.status} ${await res.text()}`);
  return res.json();
}

async function rpc(functionName, params) {
  const res = await fetch(`${BASE_URL}/rpc/${functionName}`, {
    method: 'POST',
    headers,
    body: JSON.stringify(params)
  });
  if (!res.ok) throw new Error(`RPC ${functionName}: ${res.status} ${await res.text()}`);
  // VOID functions return 204 No Content or empty body - handle gracefully
  const text = await res.text();
  return text ? JSON.parse(text) : null;
}

function calculateScores(questions, responses, scales, scoreBands) {
  const responseMap = new Map(responses.map(r => [r.question_id, r.value]));
  const scaleQuestions = new Map();

  questions.forEach(q => {
    if (!scaleQuestions.has(q.scale_id)) {
      scaleQuestions.set(q.scale_id, []);
    }
    scaleQuestions.get(q.scale_id).push(q);
  });

  const results = [];

  scales.forEach(scale => {
    const scaleQs = scaleQuestions.get(scale.id) || [];
    if (scaleQs.length === 0) return;

    let rawScore = 0;
    let answeredCount = 0;

    scaleQs.forEach(q => {
      const value = responseMap.get(q.id);
      if (value !== undefined) {
        answeredCount++;
        let score = value;
        if (q.reverse_score) {
          score = 6 - value;
        }
        rawScore += score;
      }
    });

    const minPossible = scaleQs.length * 1;
    const maxPossible = scaleQs.length * 5;
    const normalizedScore = answeredCount > 0
      ? ((rawScore - minPossible) / (maxPossible - minPossible)) * 100
      : 0;

    const bands = scoreBands.filter(b => b.scale_id === scale.id);
    let bandLabel = null;
    let bandComment = null;

    for (const band of bands) {
      if (rawScore >= band.min_score && rawScore <= band.max_score) {
        bandLabel = band.label;
        bandComment = band.comment;
        break;
      }
    }

    results.push({
      id: crypto.randomUUID(),
      participant_id: '',
      scale_id: scale.id,
      raw_score: rawScore,
      normalized_score: Math.round(normalizedScore * 100) / 100,
      band_label: bandLabel,
      band_comment: bandComment,
      created_at: new Date().toISOString(),
    });
  });

  return results;
}

async function runParticipantFlow(participantName, token = 'sample-token-123') {
  console.log(`\n=== Participant Flow: ${participantName} (token: ${token}) ===`);

  // 1. Fetch assignment by token
  const assignments = await get(`/assignments?token=eq.${token}&select=*`);
  if (!assignments.length) throw new Error(`Assignment not found for token: ${token}`);
  const assignment = assignments[0];
  console.log('Assignment:', assignment.id, '| inventory:', assignment.inventory_id, '| status:', assignment.status, '| is_single_use:', assignment.is_single_use);

  // 2. Fetch inventory
  const inventories = await get(`/inventories?id=eq.${assignment.inventory_id}&select=*`);
  if (!inventories.length) throw new Error('Inventory not found');
  const inventory = inventories[0];

  // 3. Fetch scales
  const scales = await get(`/scales?inventory_id=eq.${inventory.id}&select=*&order=order_index`);

  // 4. Fetch questions
  let allQuestions = [];
  for (const s of scales) {
    const qs = await get(`/questions?scale_id=eq.${s.id}&select=*&order=order_index`);
    allQuestions.push(...qs);
  }

  // 5. Fetch score_bands
  let allScoreBands = [];
  for (const s of scales) {
    const bands = await get(`/score_bands?scale_id=eq.${s.id}&select=*&order=min_score`);
    allScoreBands.push(...bands);
  }

  // 6. Create participant
  const participant = await post('/participants', {
    assignment_id: assignment.id,
    full_name: participantName,
    position: 'Test Position',
    department: 'Test Department',
    consent_given: true
  });
  const participantId = participant[0].id;
  console.log('Participant created:', participantId);

  // 7. Save 30 responses
  const responses = [];
  for (const q of allQuestions) {
    await post('/responses', {
      participant_id: participantId,
      question_id: q.id,
      value: 3
    });
    responses.push({ participant_id: participantId, question_id: q.id, value: 3 });
  }
  console.log('30 responses saved');

  // 8. Calculate and save results (assignment still ACTIVE)
  const calculatedResults = calculateScores(allQuestions, responses, scales, allScoreBands);
  const resultsToInsert = calculatedResults.map(r => ({
    participant_id: participantId,
    scale_id: r.scale_id,
    raw_score: r.raw_score,
    normalized_score: r.normalized_score,
    band_label: r.band_label,
    band_comment: r.band_comment
  }));
  await post('/results', resultsToInsert);
  console.log('Results saved (assignment still active)');

  // 9. Call SECURITY DEFINER function to complete participant and maybe close assignment
  await rpc('complete_participant_and_maybe_close_assignment', {
    p_participant_id: participantId,
    p_assignment_id: assignment.id
  });
  console.log('Participant completed via SECURITY DEFINER function');

  // 10. Verify results
  const results = await get(`/results?participant_id=eq.${participantId}&select=*`);
  console.log(`Results in DB: ${results.length} (expected: ${scales.length})`);
  if (results.length !== scales.length) throw new Error(`Expected ${scales.length} results, got ${results.length}`);

  // 11. Verify responses
  const responsesDb = await get(`/responses?participant_id=eq.${participantId}&select=id`);
  console.log(`Responses in DB: ${responsesDb.length} (expected: ${allQuestions.length})`);

  // 12. Verify assignment status (should still be ACTIVE since is_single_use = false)
  const updatedAssignments = await get('/assignments?id=eq.' + assignment.id + '&select=status,is_single_use');
  console.log(`Assignment status: ${updatedAssignments[0]?.status}, is_single_use: ${updatedAssignments[0]?.is_single_use}`);
  if (updatedAssignments[0]?.status !== 'active') {
    throw new Error(`Assignment should remain active for multi-use, but is ${updatedAssignments[0]?.status}`);
  }

  return { participantId, resultsCount: results.length, responsesCount: responsesDb.length };
}

async function cleanupTestData() {
  console.log('\n=== Cleaning up test data ===');
  try {
    // Delete test participants (cascades to responses and results)
    const testParticipants = await get('/participants?full_name=like.E2E%20Test%20User*&select=id');
    for (const p of testParticipants) {
      await fetch(`${BASE_URL}/participants?id=eq.${p.id}`, {
        method: 'DELETE',
        headers
      });
    }
    console.log(`Deleted ${testParticipants.length} test participants`);
  } catch (e) {
    console.log('Cleanup warning:', e.message);
  }
}

async function runAllTests() {
  console.log('=== E2E Test Suite ===');

  try {
    // Test 1: First participant (inventory 1 - sample-token-123)
    await runParticipantFlow('E2E Test User 1', 'sample-token-123');

    // Test 2: Second participant (same link, should work since is_single_use = false)
    await runParticipantFlow('E2E Test User 2', 'sample-token-123');

    // Test 3: Third participant (inventory 2 - test-token-456)
    await runParticipantFlow('E2E Test User 3', 'test-token-456');

    // Test 4: Fourth participant (same link, inventory 2 multi-use)
    await runParticipantFlow('E2E Test User 4', 'test-token-456');

    // Cleanup
    await cleanupTestData();

    console.log('\n=== ALL E2E TESTS PASSED ===');
    process.exit(0);
  } catch (err) {
    console.error('\n=== E2E TEST FAILED ===');
    console.error(err.message);
    await cleanupTestData();
    process.exit(1);
  }
}

runAllTests();