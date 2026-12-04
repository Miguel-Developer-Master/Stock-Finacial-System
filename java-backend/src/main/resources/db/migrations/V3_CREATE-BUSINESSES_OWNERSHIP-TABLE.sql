CREATE TABLE business_memberships (
                                      id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

                                      user_id UUID NOT NULL,

                                      business_id UUID NOT NULL,

                                      role VARCHAR(30) NOT NULL,

                                      joined_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

                                      CONSTRAINT fk_membership_user
                                          FOREIGN KEY (user_id)
                                              REFERENCES users(id)
                                              ON DELETE CASCADE,

                                      CONSTRAINT fk_membership_business
                                          FOREIGN KEY (business_id)
                                              REFERENCES businesses(id)
                                              ON DELETE CASCADE,

                                      CONSTRAINT unique_user_business
                                          UNIQUE (user_id, business_id),

                                      CONSTRAINT check_membership_role
                                          CHECK (role IN ('OWNER', 'ADMIN', 'MANAGER', 'EMPLOYEE'))
);