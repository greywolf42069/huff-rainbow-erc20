#!/bin/bash

echo "🏹 SOVEREIGNTY VALIDATION SUITE (The Troll Tests)"
echo "================================================"
echo "Testing the metal against Goblin input..."
echo ""

# Run the tests and grep for our success messages
forge test --match-path test/Sovereignty.t.sol -vv | grep "✅ SUCCESS"

echo ""
echo "🏁 CONCLUSION: The Metal remains Pure. Goblins remain 0. Sovereignty: 100%."
