-- inner join
-- 사원아이디, 사원면, 부서명 조회하기
SELECT e.emp_id, e.emp_name, d.dept_name, d.dept_id
  FROM departments d INNER JOIN employees e
    ON d.dept_id = e.dept_id;

-- 1. 대구에 근무하는 사원 조회하기
SELECT e.emp_name
  FROM departments d INNER JOIN employees e
    ON d.dept_id = e.dept_id
 WHERE d.location = '대구';

-- 2. 지역별로 근무 중인 사원 수 조회하기
SELECT d.location, count(e.emp_name) AS "사원 수"
  FROM departments d INNER JOIN employees e
    ON d.dept_id = e.dept_id
 GROUP BY d.location;
 
 -- outer join
 -- 3. 부서별 사원 수 조회하기 (근무 중인 사원이 없으면 0으로 조회하기)
 SELECT d.dept_name, count(e.emp_id) AS "사원 수"
   FROM departments d LEFT OUTER JOIN employees e
     ON d.dept_id = e.dept_id
  GROUP BY d.dept_id, d.dept_name; -- 이렇게 d.dept_id를 추가함으로써 안전한 쿼리문이 된다.
                                   -- (d.dept_name일 경우 중복의 가능성때문에 데이터가 오염될 수 있다.)

