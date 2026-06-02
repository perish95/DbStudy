-- 별명으로 조회
select now() as 지금;

-- from절 : 테이블 조회
select * -- * 실무 사용 금지
from members; 

-- 테이블 별명(주로 조인 or 서브쿼리에 많이 사용)
select m.member_id, m.member_name
from members m;

-- 중복제거
select distinct addr
from members;

-- where절 : 조건 작성
select member_id, member_name
from members
where member_id=12345678;

select member_id, member_name
from members
where member_name = '홍길동';

-- where절 실습
-- 1. 대구에 있는 부서 조회하기
select dept_name
from departments
where location = '대구';

-- 2. 부서번호가 1이고, 급여가 3백만 이상인 사원 조회하기
select *
from employees
where dept_id = 1 and salary >= 3000000;

-- 3.급여가 3백반 ~ 5백만 사이인 사원 조회하기
select * 
from employees
where salary between 3000000 and 5000000;

-- 4. 직급이 '과장'. '부장'인 사원 조회하기
select *
from employees
where position = '과장' or position = '부장';
-- where position in ('과장', '부장');

-- 5. 직급이 '과장'. '부장'이 아닌 사원 조회하기
select *
from employees
where !(position = '과장' or position = '부장');
-- where position not in ('과장', '부장');

-- 6. 이름이 '한'으로 시작하는 사원 조회하기
select *
from employees
where emp_name like '한%';
-- where emp_name like concat('한', '%'); -- 이걸로 사용하는 것이 좋다. 
-- concat의 파라미터 수가 2개 밖에 지원이 안 될 수도 있다. 
-- where emp_name like concat('%', concat('한','%')); 그러면 2번 쓰면 해결됨

-- group by 절 / having 절

-- 직급별 급여 평균 조회하기
select position, avg(salary)
from employees
group by position;

-- 부서별 사원 수 조회하기
select dept_id, count(*) -- 모든 칼럼 중 어느 한 칼럼이라도 값을 가지고 있으면 갯수에 포함
from employees
group by dept_id;

-- 직급이 과장인 사원 수 조회하기
select position, count(*)
from employees
where position = '과장'
group by position;

-- 급여 평균이 5백만 이상인 직급조회
select position, avg(salary) as salary_avg -- 별명을 이용해서 having에서 별명을 사용하여 조건문을 작성 가능하게 함
from employees
group by position
having salary_avg >= 5000000;

-- order by절 / limit절
-- 높은 급여 순
select * 
from employees
order by salary;

-- 가장 급여가 높은 사람
SELECT * 
FROM employees
ORDER BY salary DESC
LIMIT 0, 1; -- 변수 처리를 할 확률이 높은 부분이므로 0, 1로 표현하는 것이 좋다.
-- 오라클은 limit이 없어서 서브쿼리를 통해서 구현이 필요하다.










