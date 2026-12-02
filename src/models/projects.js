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

  const result = await db.query(query, [organizationId])

  return result.rows
}

const getUpcomingProjects = async (numberOfProjects) => {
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

  const result = await db.query(query, [numberOfProjects])

  return result.rows
}

const getProjectDetails = async (projectId) => {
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

  const result = await db.query(query, [projectId])

  return result.rows.length > 0
    ? result.rows[0]
    : null
}

export {
  getAllProjects,
  getProjectsByOrganizationId,
  getUpcomingProjects,
  getProjectDetails
}
 