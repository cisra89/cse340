import db from "./db.js"

const getAllProjects = async () => {
  const query = `
    SELECT
      project_id,
      name,
      description
    FROM service_project
    ORDER BY name;
  `

  const result = await db.query(query)

  return result.rows
}

const getProjectsByOrganizationId = async (organizationId) => {
  const query = `
    SELECT
      project_id,
      organization_id,
      name,
      description,
      location,
      project_date
    FROM service_project
    WHERE organization_id = $1
    ORDER BY project_date;
  `

  const result = await db.query(
    query,
    [organizationId]
  )

  return result.rows
}

const getUpcomingProjects = async (
  numberOfProjects
) => {
  const query = `
    SELECT
      sp.project_id,
      sp.name,
      sp.description,
      sp.project_date,
      sp.location,
      sp.organization_id,
      o.name AS organization_name
    FROM service_project sp
    JOIN organization o
      ON sp.organization_id = o.organization_id
    WHERE sp.project_date >= CURRENT_DATE
    ORDER BY sp.project_date
    LIMIT $1;
  `

  const result = await db.query(
    query,
    [numberOfProjects]
  )

  return result.rows
}

const getProjectDetails = async (
  projectId
) => {
  const query = `
    SELECT
      sp.project_id,
      sp.name,
      sp.description,
      sp.project_date,
      sp.location,
      sp.organization_id,
      o.name AS organization_name
    FROM service_project sp
    JOIN organization o
      ON sp.organization_id = o.organization_id
    WHERE sp.project_id = $1;
  `

  const result = await db.query(
    query,
    [projectId]
  )

  return result.rows.length > 0
    ? result.rows[0]
    : null
}

const createProject = async (
  title,
  description,
  location,
  date,
  organizationId
) => {

  const query = `
    INSERT INTO service_project (
      name,
      description,
      location,
      project_date,
      organization_id
    )
    VALUES ($1, $2, $3, $4, $5)
    RETURNING project_id;
  `

  const result = await db.query(
    query,
    [
      title,
      description,
      location,
      date,
      organizationId
    ]
  )

  if (result.rows.length === 0) {
    throw new Error(
      "Failed to create project"
    )
  }

  return result.rows[0].project_id
}

const updateProject = async (
  projectId,
  title,
  description,
  location,
  date,
  organizationId
) => {

  const query = `
    UPDATE service_project
    SET
      name = $1,
      description = $2,
      location = $3,
      project_date = $4,
      organization_id = $5
    WHERE project_id = $6
    RETURNING project_id;
  `

  const result = await db.query(
    query,
    [
      title,
      description,
      location,
      date,
      organizationId,
      projectId
    ]
  )

  if (result.rows.length === 0) {
    throw new Error(
      "Project not found"
    )
  }

  return result.rows[0].project_id
}

export {
  getAllProjects,
  getProjectsByOrganizationId,
  getUpcomingProjects,
  getProjectDetails,
  createProject,
  updateProject
}