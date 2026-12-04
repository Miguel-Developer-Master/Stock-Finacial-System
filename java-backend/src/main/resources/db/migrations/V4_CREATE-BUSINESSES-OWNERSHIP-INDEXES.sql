CREATE INDEX idx_memberships_user
    ON business_memberships(user_id);

CREATE INDEX idx_memberships_business
    ON business_memberships(business_id);