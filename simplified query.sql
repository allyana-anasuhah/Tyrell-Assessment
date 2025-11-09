SELECT 
    j.id,
    j.name,
    j.media_id,
    j.job_category_id,
    j.job_type_id,
    j.description,
    j.detail,
    j.business_skill,
    j.knowledge,
    j.location,
    j.activity,
    j.academic_degree_doctor,
    j.academic_degree_master,
    j.academic_degree_professional,
    j.academic_degree_bachelor,
    j.salary_statistic_group,
    j.salary_range_first_year,
    j.salary_range_average,
    j.salary_range_remarks,
    j.restriction,
    j.estimated_total_workers,
    j.remarks,
    j.url,
    j.seo_description,
    j.seo_keywords,
    j.sort_order,
    j.publish_status,
    j.version,
    j.created_by,
    j.created,
    j.modified,
    j.deleted
FROM jobs j
INNER JOIN job_categories jc ON jc.id = j.job_category_id AND jc.deleted IS NULL
INNER JOIN job_types jt ON jt.id = j.job_type_id AND jt.deleted IS NULL
LEFT JOIN jobs_personalities jp  ON jp.job_id = j.id
LEFT JOIN personalities p ON p.id = jp.personality_id AND p.deleted IS NULL
LEFT JOIN jobs_practical_skills jps ON jps.job_id = j.id
LEFT JOIN practical_skills ps ON ps.id = jps.practical_skill_id AND ps.deleted IS NULL
LEFT JOIN jobs_basic_abilities jba ON jba.job_id = j.id
LEFT JOIN basic_abilities ba ON ba.id = jba.basic_ability_id AND ba.deleted IS NULL
LEFT JOIN jobs_tools jt2 ON jt2.job_id = j.id
LEFT JOIN affiliates t ON t.id = jt2.affiliate_id AND t.type = 1 AND t.deleted IS NULL
LEFT JOIN jobs_career_paths jcp ON jcp.job_id = j.id
LEFT JOIN affiliates cp ON cp.id = jcp.affiliate_id AND cp.type = 3 AND cp.deleted IS NULL
LEFT JOIN jobs_rec_qualifications jrq ON jrq.job_id = j.id
LEFT JOIN affiliates rq1 ON rq1.id = jrq.affiliate_id AND rq1.type = 2 AND rq1.deleted IS NULL
LEFT JOIN jobs_req_qualifications jrq2 ON jrq2.job_id = j.id
LEFT JOIN affiliates rq2 ON rq2.id = jrq2.affiliate_id AND rq2.type = 2 AND rq2.deleted IS NULL
WHERE j.publish_status = 1
    AND j.deleted IS NULL
    AND CONCAT_WS(
        ' ',
        j.name, j.description, j.detail, j.business_skill, j.knowledge,
        j.location, j.activity, j.salary_statistic_group,
        j.salary_range_remarks, j.restriction, j.remarks,
        jc.name, jt.name,
        p.name, ps.name, ba.name, t.name, cp.name, rq1.name, rq2.name
    ) LIKE '%キャビンアテンダント%'
ORDER BY 
    j.sort_order DESC,
    j.id DESC
LIMIT 50 OFFSET 0;