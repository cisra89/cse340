CREATE TABLE organization (
    organization_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    contact_email VARCHAR(255) NOT NULL,
    logo_filename VARCHAR(255) NOT NULL
);

CREATE TABLE service_project (
    project_id SERIAL PRIMARY KEY,
    organization_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    location VARCHAR(255) NOT NULL,
    project_date DATE NOT NULL,

    CONSTRAINT fk_organization
        FOREIGN KEY (organization_id)
        REFERENCES organization(organization_id)
        ON DELETE CASCADE
);

CREATE TABLE category (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE project_category (
    project_id INT NOT NULL,
    category_id INT NOT NULL,

    PRIMARY KEY (project_id, category_id),

    CONSTRAINT fk_project
        FOREIGN KEY (project_id)
        REFERENCES service_project(project_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_category
        FOREIGN KEY (category_id)
        REFERENCES category(category_id)
        ON DELETE CASCADE
);

INSERT INTO organization (
    name,
    description,
    contact_email,
    logo_filename
)
VALUES
(
    'BrightFuture Builders',
    'A nonprofit focused on improving community infrastructure through sustainable construction projects.',
    'info@brightfuturebuilders.org',
    'brightfuture-logo.png'
),
(
    'GreenHarvest Growers',
    'An urban farming collective promoting food sustainability and education in local neighborhoods.',
    'contact@greenharvest.org',
    'greenharvest-logo.png'
),
(
    'UnityServe Volunteers',
    'A volunteer coordination group supporting local charities and service initiatives.',
    'hello@unityserve.org',
    'unityserve-logo.png'
);

INSERT INTO category (name)
VALUES
('Education'),
('Environment'),
('Community Service');

INSERT INTO service_project (
    organization_id,
    name,
    description,
    location,
    project_date
)
VALUES

-- BrightFuture Builders

(
    1,
    'Park Renovation',
    'Renovate community park facilities.',
    'Downtown Park',
    '2027-03-15'
),
(
    1,
    'Playground Expansion',
    'Expand recreation areas for children.',
    'Westside Playground',
    '2027-04-01'
),
(
    1,
    'Community Center Repair',
    'Repair and modernize the community center.',
    'Community Center',
    '2027-04-20'
),
(
    1,
    'Bridge Improvement',
    'Improve pedestrian bridge safety.',
    'River Crossing',
    '2027-05-10'
),
(
    1,
    'Neighborhood Beautification',
    'Enhance public spaces in residential areas.',
    'Oak Street',
    '2027-05-25'
),

-- GreenHarvest Growers

(
    2,
    'Urban Garden Initiative',
    'Create gardens in urban neighborhoods.',
    'North District',
    '2027-03-18'
),
(
    2,
    'Tree Planting Day',
    'Plant trees throughout the city.',
    'Central Park',
    '2027-04-05'
),
(
    2,
    'Sustainability Workshop',
    'Teach sustainable gardening practices.',
    'Library Hall',
    '2027-04-22'
),
(
    2,
    'Food Security Project',
    'Grow produce for local food banks.',
    'Community Farm',
    '2027-05-12'
),
(
    2,
    'Composting Campaign',
    'Promote composting and waste reduction.',
    'City Gardens',
    '2027-06-01'
),

-- UnityServe Volunteers

(
    3,
    'Food Drive',
    'Collect food for families in need.',
    'Town Square',
    '2027-03-20'
),
(
    3,
    'Community Tutoring',
    'Provide tutoring services to students.',
    'Youth Center',
    '2027-04-08'
),
(
    3,
    'Senior Assistance',
    'Assist elderly residents with daily tasks.',
    'Senior Center',
    '2027-04-28'
),
(
    3,
    'Neighborhood Cleanup',
    'Volunteer cleanup project.',
    'East District',
    '2027-05-15'
),
(
    3,
    'Charity Fundraiser',
    'Raise funds for local charities.',
    'Convention Hall',
    '2027-06-08'
);

INSERT INTO project_category (
    project_id,
    category_id
)
VALUES
(1,2),
(2,3),
(3,3),
(4,3),
(5,2),

(6,2),
(7,2),
(8,1),
(9,2),
(10,2),

(11,3),
(12,1),
(13,3),
(14,3),
(15,3);

