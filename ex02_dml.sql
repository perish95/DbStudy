-- INSERT
use member_db;

insert into members(member_id, member_name, member_number, addr, phone1, phone2, height, debut_date)
values ('12346666', '홍길동', 1, 'kr', '010', '11111111', 100, now()); -- now와 sysdate의 차이: now는 쿼리시작 시점, sysdate는 함수가 실행된 시간

-- UPDATE
update members
set member_name = '김철수'
where member_id = '12345678'; -- 조건은 pk를 사용할 것

-- DELETE
-- delete from members
-- where member_id = '12345678';

-- visit_history table INSERT
insert into visit_history(mem_id, visited_at)
values ('12345678', now());

