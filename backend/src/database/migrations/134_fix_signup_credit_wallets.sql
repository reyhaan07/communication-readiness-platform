-- Self sign-ups (POST /auth/register-candidate) were given a 5-credit wallet. A coin costs
-- 10 credits, so those students had 0 coins and could never start an interview.
-- Give every untouched wallet of that kind (exactly 5 credits, no transaction ever recorded)
-- the policy's starting balance. Wallets that have been used are left alone.

UPDATE credit.credit_accounts ca
SET balance = COALESCE((SELECT initial_credit_amount FROM credit.credit_policies
                        WHERE scope_type = 'GLOBAL' AND is_active = TRUE
                        ORDER BY created_at ASC LIMIT 1), 50),
    updated_at = now()
WHERE ca.balance = 5
  AND NOT EXISTS (SELECT 1 FROM credit.credit_transactions t WHERE t.account_id = ca.id);
