CREATE TABLE businesses (
                            id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

                            name VARCHAR(150) NOT NULL,

                            document VARCHAR(30),

                            created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);