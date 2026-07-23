-- ============================================
-- Cima Group V2 Database Schema
-- Database : PostgreSQL
-- Platform : Supabase
-- Version  : 1.0.0
-- ============================================

-- Enable required extension

CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- ============================================
-- Helper Functions
-- ============================================

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- ============================================
-- Master Tables
-- ============================================

CREATE TABLE brands (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    name TEXT NOT NULL,

    slug TEXT NOT NULL,

    logo_url TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_brands_name UNIQUE (name),

    CONSTRAINT uq_brands_slug UNIQUE (slug)
);

CREATE TABLE categories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    brand_id UUID NOT NULL,

    name TEXT NOT NULL,

    sort_order INTEGER NOT NULL DEFAULT 0,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT chk_categories_sort_order
    CHECK (sort_order >= 0),
    
    CONSTRAINT uq_categories_brand_name
    UNIQUE (brand_id, name),

    CONSTRAINT fk_categories_brand
        FOREIGN KEY (brand_id)
        REFERENCES brands(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE option_templates (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    brand_id UUID NOT NULL,

    name TEXT NOT NULL,

    description TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_option_templates_brand_name
        UNIQUE (brand_id, name),

    CONSTRAINT fk_option_templates_brand
        FOREIGN KEY (brand_id)
        REFERENCES brands(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE option_groups (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    option_template_id UUID NOT NULL,

    name TEXT NOT NULL,

    input_type TEXT NOT NULL,

    min_select INTEGER NOT NULL DEFAULT 0,

    max_select INTEGER NOT NULL DEFAULT 1,

    sort_order INTEGER NOT NULL DEFAULT 0,

    is_required BOOLEAN NOT NULL DEFAULT FALSE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT chk_option_groups_input_type
        CHECK (
            input_type IN ('radio', 'checkbox', 'select', 'textarea')
        ),

    CONSTRAINT chk_option_groups_min_select
        CHECK (min_select >= 0),

    CONSTRAINT chk_option_groups_max_select
        CHECK (max_select >= 0),
        
    CONSTRAINT chk_option_groups_selection
        CHECK (min_select <= max_select),
    
    CONSTRAINT uq_option_groups_template_name
        UNIQUE (option_template_id, name),
    
    CONSTRAINT fk_option_groups_template
        FOREIGN KEY (option_template_id)
        REFERENCES option_templates(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE option_choices (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    option_group_id UUID NOT NULL,

    name TEXT NOT NULL,

    additional_price INTEGER NOT NULL DEFAULT 0,

    sort_order INTEGER NOT NULL DEFAULT 0,

    is_default BOOLEAN NOT NULL DEFAULT FALSE,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT chk_option_choices_price
    CHECK (additional_price >= 0),

    CONSTRAINT chk_option_choices_sort_order
        CHECK (sort_order >= 0),

    CONSTRAINT uq_option_choices_group_name
        UNIQUE (option_group_id, name),

    CONSTRAINT fk_option_choices_group
        FOREIGN KEY (option_group_id)
        REFERENCES option_groups(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE products (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    brand_id UUID NOT NULL,

    category_id UUID NOT NULL,

    option_template_id UUID,

    name TEXT NOT NULL,

    description TEXT,

    image_url TEXT,

    price INTEGER NOT NULL,

    sort_order INTEGER NOT NULL DEFAULT 0,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT chk_products_price
        CHECK (price >= 0),

    CONSTRAINT chk_products_sort_order
        CHECK (sort_order >= 0),

    CONSTRAINT uq_products_brand_name
        UNIQUE (brand_id, name),

    CONSTRAINT fk_products_brand
        FOREIGN KEY (brand_id)
        REFERENCES brands(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id)
        REFERENCES categories(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_products_option_template
        FOREIGN KEY (option_template_id)
        REFERENCES option_templates(id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);