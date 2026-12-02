#!/bin/bash
# Curl proof: Anon RLS hardening verification
# Tests that anon cannot read other users' data

API_URL="http://127.0.0.1:54321/rest/v1"
ANON_KEY="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub255IiwiZXhwIjoxOTgzODEyOTk2fQ.CRXP1A7WOeoJeXxjNni43kdQwgnWNReilDMblYTn_I0"

echo "=== ANON RLS HARDENING CURL PROOF ==="
echo ""

# Test 1: Anon cannot list assignments without token filter
echo "TEST 1: Anon cannot list all assignments (no token filter)"
curl -s -X GET "$API_URL/assignments?select=*" \
  -H "apikey: $ANON_KEY" \
  -H "Authorization: Bearer $ANON_KEY" | jq '.'
echo ""

# Test 2: Anon can read assignment by exact token
echo "TEST 2: Anon can read assignment by valid token"
curl -s -X GET "$API_URL/assignments?token=eq.sample-token-123&select=*" \
  -H "apikey: $ANON_KEY" \
  -H "Authorization: Bearer $ANON_KEY" | jq '.'
echo ""

# Test 3: Anon cannot read participants without valid assignment
echo "TEST 3: Anon cannot list participants (no valid assignment context)"
curl -s -X GET "$API_URL/participants?select=*" \
  -H "apikey: $ANON_KEY" \
  -H "Authorization: Bearer $ANON_KEY" | jq '.'
echo ""

# Test 4: Anon cannot read responses
echo "TEST 4: Anon cannot list responses"
curl -s -X GET "$API_URL/responses?select=*" \
  -H "apikey: $ANON_KEY" \
  -H "Authorization: Bearer $ANON_KEY" | jq '.'
echo ""

# Test 5: Anon cannot read results (no policy exists)
echo "TEST 5: Anon cannot read results"
curl -s -X GET "$API_URL/results?select=*" \
  -H "apikey: $ANON_KEY" \
  -H "Authorization: Bearer $ANON_KEY" | jq '.'
echo ""

# Test 6: RPC get_participant_flow_by_token with valid token
echo "TEST 6: RPC get_participant_flow_by_token with valid token"
curl -s -X POST "$API_URL/rpc/get_participant_flow_by_token" \
  -H "apikey: $ANON_KEY" \
  -H "Authorization: Bearer $ANON_KEY" \
  -H "Content-Type: application/json" \
  -d '{"p_token": "sample-token-123"}' | jq '.'
echo ""

# Test 7: RPC get_participant_flow_by_token with invalid token
echo "TEST 7: RPC get_participant_flow_by_token with invalid token"
curl -s -X POST "$API_URL/rpc/get_participant_flow_by_token" \
  -H "apikey: $ANON_KEY" \
  -H "Authorization: Bearer $ANON_KEY" \
  -H "Content-Type: application/json" \
  -d '{"p_token": "invalid-token"}' | jq '.'
echo ""

# Test 8: RPC create_participant_with_token
echo "TEST 8: RPC create_participant_with_token"
curl -s -X POST "$API_URL/rpc/create_participant_with_token" \
  -H "apikey: $ANON_KEY" \
  -H "Authorization: Bearer $ANON_KEY" \
  -H "Content-Type: application/json" \
  -d '{"p_token": "sample-token-123", "p_full_name": "Curl Test User", "p_position": "Developer", "p_department": "IT"}' | jq '.'
echo ""

# Test 9: Try to read admin_profiles as anon (should fail)
echo "TEST 9: Anon cannot read admin_profiles"
curl -s -X GET "$API_URL/admin_profiles?select=*" \
  -H "apikey: $ANON_KEY" \
  -H "Authorization: Bearer $ANON_KEY" | jq '.'
echo ""

echo "=== PROOF COMPLETE ==="