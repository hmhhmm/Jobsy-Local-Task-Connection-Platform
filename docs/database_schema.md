# Jobsy Database Schema

This document outlines the complete database schema for the Jobsy community task marketplace application.

## Database Overview

- **Database**: PostgreSQL 14+
- **ORM**: Prisma (Node.js) / Hive (Flutter)
- **Cache**: Redis for session management and real-time data

## Core Tables

### 1. Users Table

```sql
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20),
    profile_image_url TEXT,
    user_type user_type_enum NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE,
    is_premium BOOLEAN DEFAULT FALSE,
    rating DECIMAL(3,2),
    total_reviews INTEGER DEFAULT 0,
    bio TEXT,
    hourly_rate DECIMAL(10,2),
    background_check_completed BOOLEAN DEFAULT FALSE,
    preferred_language VARCHAR(10) DEFAULT 'en',
    preferences JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TYPE user_type_enum AS ENUM ('user', 'worker');
```

### 2. User Skills Table

```sql
CREATE TABLE user_skills (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    skill_name VARCHAR(100) NOT NULL,
    skill_level skill_level_enum DEFAULT 'beginner',
    verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TYPE skill_level_enum AS ENUM ('beginner', 'intermediate', 'expert');
```

### 3. User Certifications Table

```sql
CREATE TABLE user_certifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    certification_name VARCHAR(255) NOT NULL,
    issuing_organization VARCHAR(255),
    certificate_url TEXT,
    issued_date DATE,
    expiry_date DATE,
    verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

### 4. Locations Table

```sql
CREATE TABLE locations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    latitude DECIMAL(10,8) NOT NULL,
    longitude DECIMAL(11,8) NOT NULL,
    address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    is_primary BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

### 5. Tasks Table

```sql
CREATE TABLE tasks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    worker_id UUID REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    category VARCHAR(100) NOT NULL,
    status task_status_enum DEFAULT 'open',
    budget DECIMAL(10,2) NOT NULL,
    budget_type budget_type_enum NOT NULL,
    location_id UUID REFERENCES locations(id),
    scheduled_date TIMESTAMP WITH TIME ZONE NOT NULL,
    estimated_duration DECIMAL(5,2), -- in hours
    is_urgent BOOLEAN DEFAULT FALSE,
    is_recurring BOOLEAN DEFAULT FALSE,
    recurrence_pattern JSONB,
    additional_details JSONB,
    preferred_language VARCHAR(10) DEFAULT 'en',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TYPE task_status_enum AS ENUM ('open', 'assigned', 'in_progress', 'completed', 'cancelled', 'expired');
CREATE TYPE budget_type_enum AS ENUM ('fixed', 'hourly', 'negotiable');
```

### 6. Task Skills Table

```sql
CREATE TABLE task_skills (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    task_id UUID REFERENCES tasks(id) ON DELETE CASCADE,
    skill_name VARCHAR(100) NOT NULL,
    required_level skill_level_enum DEFAULT 'beginner',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

### 7. Task Images Table

```sql
CREATE TABLE task_images (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    task_id UUID REFERENCES tasks(id) ON DELETE CASCADE,
    image_url TEXT NOT NULL,
    image_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

### 8. Task Applications Table

```sql
CREATE TABLE task_applications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    task_id UUID REFERENCES tasks(id) ON DELETE CASCADE,
    worker_id UUID REFERENCES users(id) ON DELETE CASCADE,
    proposal TEXT,
    proposed_rate DECIMAL(10,2),
    estimated_completion_time DECIMAL(5,2), -- in hours
    status application_status_enum DEFAULT 'pending',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(task_id, worker_id)
);

CREATE TYPE application_status_enum AS ENUM ('pending', 'accepted', 'rejected', 'withdrawn');
```

### 9. Messages Table

```sql
CREATE TABLE messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    chat_id UUID REFERENCES chats(id) ON DELETE CASCADE,
    sender_id UUID REFERENCES users(id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    message_type message_type_enum DEFAULT 'text',
    attachment_url TEXT,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TYPE message_type_enum AS ENUM ('text', 'image', 'file', 'system');
```

### 10. Chats Table

```sql
CREATE TABLE chats (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    task_id UUID REFERENCES tasks(id) ON DELETE CASCADE,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    worker_id UUID REFERENCES users(id) ON DELETE CASCADE,
    last_message_id UUID REFERENCES messages(id),
    unread_count_user INTEGER DEFAULT 0,
    unread_count_worker INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

### 11. Payments Table

```sql
CREATE TABLE payments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    task_id UUID REFERENCES tasks(id) ON DELETE CASCADE,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    worker_id UUID REFERENCES users(id) ON DELETE CASCADE,
    amount DECIMAL(10,2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'MYR',
    status payment_status_enum DEFAULT 'pending',
    payment_type payment_type_enum NOT NULL,
    payment_method payment_method_enum,
    transaction_id VARCHAR(255),
    stripe_payment_intent_id VARCHAR(255),
    escrow_release_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TYPE payment_status_enum AS ENUM ('pending', 'completed', 'failed', 'refunded', 'disputed');
CREATE TYPE payment_type_enum AS ENUM ('escrow', 'direct', 'subscription');
CREATE TYPE payment_method_enum AS ENUM ('credit_card', 'grabpay', 'duitnow', 'fpx', 'bank_transfer');
```

### 12. Reviews Table

```sql
CREATE TABLE reviews (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    task_id UUID REFERENCES tasks(id) ON DELETE CASCADE,
    reviewer_id UUID REFERENCES users(id) ON DELETE CASCADE,
    reviewed_id UUID REFERENCES users(id) ON DELETE CASCADE,
    rating INTEGER CHECK (rating >= 1 AND rating <= 5) NOT NULL,
    comment TEXT,
    is_public BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(task_id, reviewer_id, reviewed_id)
);
```

### 13. Notifications Table

```sql
CREATE TABLE notifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    notification_type notification_type_enum NOT NULL,
    reference_id UUID, -- task_id, payment_id, etc.
    reference_type VARCHAR(50),
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TYPE notification_type_enum AS ENUM (
    'task_created', 'task_assigned', 'task_completed',
    'payment_received', 'payment_released', 'payment_disputed',
    'message_received', 'application_received', 'application_accepted',
    'review_received', 'system_announcement'
);
```

### 14. Background Checks Table

```sql
CREATE TABLE background_checks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    status background_check_status_enum DEFAULT 'pending',
    provider VARCHAR(100),
    reference_number VARCHAR(255),
    completed_at TIMESTAMP WITH TIME ZONE,
    expires_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TYPE background_check_status_enum AS ENUM ('pending', 'in_progress', 'passed', 'failed', 'expired');
```

### 15. Subscriptions Table

```sql
CREATE TABLE subscriptions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    plan_type subscription_plan_enum NOT NULL,
    status subscription_status_enum DEFAULT 'active',
    stripe_subscription_id VARCHAR(255),
    current_period_start TIMESTAMP WITH TIME ZONE,
    current_period_end TIMESTAMP WITH TIME ZONE,
    cancel_at_period_end BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE TYPE subscription_plan_enum AS ENUM ('worker_boost', 'user_priority');
CREATE TYPE subscription_status_enum AS ENUM ('active', 'canceled', 'past_due', 'unpaid');
```

## Indexes

```sql
-- Performance indexes
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_user_type ON users(user_type);
CREATE INDEX idx_users_location ON users USING GIST (point(latitude, longitude));
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_tasks_category ON tasks(category);
CREATE INDEX idx_tasks_scheduled_date ON tasks(scheduled_date);
CREATE INDEX idx_tasks_location ON tasks USING GIST (point(latitude, longitude));
CREATE INDEX idx_messages_chat_id ON messages(chat_id);
CREATE INDEX idx_messages_created_at ON messages(created_at);
CREATE INDEX idx_payments_status ON payments(status);
CREATE INDEX idx_notifications_user_id ON notifications(user_id);
CREATE INDEX idx_notifications_is_read ON notifications(is_read);

-- Full-text search indexes
CREATE INDEX idx_tasks_search ON tasks USING GIN (to_tsvector('english', title || ' ' || description));
CREATE INDEX idx_users_search ON users USING GIN (to_tsvector('english', name || ' ' || COALESCE(bio, '')));
```

## Views

### 1. Task Summary View

```sql
CREATE VIEW task_summary AS
SELECT 
    t.id,
    t.title,
    t.description,
    t.category,
    t.status,
    t.budget,
    t.budget_type,
    t.scheduled_date,
    t.is_urgent,
    t.is_recurring,
    u.name as user_name,
    u.rating as user_rating,
    l.city,
    l.state,
    COUNT(ta.id) as application_count,
    COUNT(ti.id) as image_count
FROM tasks t
JOIN users u ON t.user_id = u.id
JOIN locations l ON t.location_id = l.id
LEFT JOIN task_applications ta ON t.id = ta.task_id AND ta.status = 'pending'
LEFT JOIN task_images ti ON t.id = ti.task_id
GROUP BY t.id, u.name, u.rating, l.city, l.state;
```

### 2. Worker Profile View

```sql
CREATE VIEW worker_profile AS
SELECT 
    u.id,
    u.name,
    u.email,
    u.rating,
    u.total_reviews,
    u.hourly_rate,
    u.bio,
    u.is_verified,
    u.background_check_completed,
    l.city,
    l.state,
    array_agg(DISTINCT us.skill_name) as skills,
    array_agg(DISTINCT uc.certification_name) as certifications,
    COUNT(DISTINCT t.id) as completed_tasks,
    AVG(r.rating) as average_rating
FROM users u
LEFT JOIN user_skills us ON u.id = us.user_id
LEFT JOIN user_certifications uc ON u.id = uc.user_id
LEFT JOIN locations l ON u.id = l.user_id AND l.is_primary = TRUE
LEFT JOIN tasks t ON u.id = t.worker_id AND t.status = 'completed'
LEFT JOIN reviews r ON u.id = r.reviewed_id
WHERE u.user_type = 'worker'
GROUP BY u.id, l.city, l.state;
```

## Triggers

### 1. Update Task Status Trigger

```sql
CREATE OR REPLACE FUNCTION update_task_status()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.status = 'completed' THEN
        -- Update worker stats
        UPDATE users 
        SET total_reviews = total_reviews + 1
        WHERE id = NEW.worker_id;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER task_status_trigger
    AFTER UPDATE ON tasks
    FOR EACH ROW
    EXECUTE FUNCTION update_task_status();
```

### 2. Update User Rating Trigger

```sql
CREATE OR REPLACE FUNCTION update_user_rating()
RETURNS TRIGGER AS $$
BEGIN
    -- Update average rating for reviewed user
    UPDATE users 
    SET rating = (
        SELECT AVG(rating) 
        FROM reviews 
        WHERE reviewed_id = NEW.reviewed_id
    )
    WHERE id = NEW.reviewed_id;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER user_rating_trigger
    AFTER INSERT OR UPDATE ON reviews
    FOR EACH ROW
    EXECUTE FUNCTION update_user_rating();
```

## Data Migration Scripts

### 1. Initial Data Setup

```sql
-- Insert default categories
INSERT INTO task_categories (name, description, icon) VALUES
('Cleaning', 'House cleaning and maintenance services', 'cleaning'),
('Gardening', 'Landscaping and garden maintenance', 'gardening'),
('Handyman', 'Repairs and assembly services', 'handyman'),
('Moving', 'Moving and delivery services', 'moving'),
('Pet Care', 'Pet sitting and walking services', 'pet_care'),
('Tutoring', 'Educational and tutoring services', 'tutoring'),
('Technology', 'IT and technology support', 'technology'),
('Beauty', 'Beauty and personal care services', 'beauty');

-- Insert default skills
INSERT INTO skills (name, category, description) VALUES
('Deep Cleaning', 'Cleaning', 'Professional deep cleaning services'),
('Window Cleaning', 'Cleaning', 'Window and glass cleaning'),
('Lawn Mowing', 'Gardening', 'Lawn maintenance and mowing'),
('Landscaping', 'Gardening', 'Landscape design and implementation'),
('Furniture Assembly', 'Handyman', 'IKEA and furniture assembly'),
('Plumbing', 'Handyman', 'Basic plumbing repairs'),
('Electrical', 'Handyman', 'Basic electrical work'),
('Moving Assistance', 'Moving', 'Moving and packing assistance'),
('Pet Walking', 'Pet Care', 'Dog walking and pet care'),
('Math Tutoring', 'Tutoring', 'Mathematics tutoring services'),
('Computer Repair', 'Technology', 'Computer and device repair'),
('Hair Styling', 'Beauty', 'Hair cutting and styling services');
```

## Backup and Recovery

### 1. Automated Backups

```bash
#!/bin/bash
# Daily backup script
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="/backups/jobsy"
DB_NAME="jobsy_production"

# Create backup
pg_dump -h localhost -U postgres -d $DB_NAME > $BACKUP_DIR/jobsy_$DATE.sql

# Compress backup
gzip $BACKUP_DIR/jobsy_$DATE.sql

# Keep only last 30 days of backups
find $BACKUP_DIR -name "jobsy_*.sql.gz" -mtime +30 -delete
```

### 2. Recovery Procedure

```sql
-- Restore from backup
-- pg_restore -h localhost -U postgres -d jobsy_production backup_file.sql

-- Verify data integrity
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM tasks;
SELECT COUNT(*) FROM payments;
```

## Security Considerations

1. **Data Encryption**: All sensitive data encrypted at rest
2. **Connection Security**: SSL/TLS for all database connections
3. **Access Control**: Role-based access control (RBAC)
4. **Audit Logging**: All data modifications logged
5. **Backup Encryption**: All backups encrypted
6. **GDPR Compliance**: Data retention and deletion policies

## Performance Optimization

1. **Connection Pooling**: Use connection pooling for efficient database connections
2. **Query Optimization**: Regular query performance monitoring
3. **Indexing Strategy**: Strategic indexes for common queries
4. **Partitioning**: Large tables partitioned by date
5. **Caching**: Redis caching for frequently accessed data
6. **Read Replicas**: Read replicas for scaling read operations
