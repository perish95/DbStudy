-- 서브 쿼리

-- 중첩 서브 쿼리(결과가 1개인 단일 행 서브쿼리)
SELECT *
FROM employees
WHERE salary > (SELECT AVG(salary)
                  FROM employees);
                  
-- 중첩 서브쿼리(결과가 2개 이상인 다중 행 서브쿼리)
SELECT *
FROM employees
WHERE dept_id in  -- 다중행 쿼리이니 '=' 대신 'in'을 쓰는 것이 안전하다.
    (SELECT dept_id
    FROM departments
    WHERE dept_name = '영업부' or dept_name = '인사부');
    
