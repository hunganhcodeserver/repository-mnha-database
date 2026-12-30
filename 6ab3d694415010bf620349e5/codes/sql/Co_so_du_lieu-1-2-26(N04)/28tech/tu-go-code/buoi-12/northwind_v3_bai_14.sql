-- MNHA Offline SQL: JOIN, GROUP BY, subquery, index
DROP TABLE IF EXISTS sinh_vien;
DROP TABLE IF EXISTS lop;
CREATE TABLE lop (id INTEGER, ten TEXT);
CREATE TABLE sinh_vien (id INTEGER, ten TEXT, lop_id INTEGER, diem REAL);
INSERT INTO lop VALUES (1, 'CNTT'), (2, 'ATTT');
INSERT INTO sinh_vien VALUES (1, 'An', 1, 9.5), (2, 'Binh', 1, 8.0), (3, 'Lan', 2, 9.0);
CREATE INDEX idx_sv_lop ON sinh_vien(lop_id);
SELECT sv.ten, l.ten AS lop, sv.diem FROM sinh_vien sv LEFT JOIN lop l ON sv.lop_id = l.id ORDER BY sv.diem DESC;
SELECT lop_id, COUNT(*) AS si_so, AVG(diem) AS diem_tb FROM sinh_vien GROUP BY lop_id HAVING COUNT(*) >= 1;
SELECT ten FROM sinh_vien WHERE lop_id IN (SELECT id FROM lop WHERE ten = 'CNTT');
