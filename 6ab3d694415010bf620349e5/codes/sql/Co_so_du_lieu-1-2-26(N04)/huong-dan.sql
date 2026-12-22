SELECT [DISTINCT] 
    cot_1, 
    cot_2, 
    HAM_TONG_HOP(cot_3) AS ten_cot_ket_qua
FROM ten_bang_1
    -- Chon 1 trong cac loai JOIN duoi day tuy theo nhu cau:
    INNER JOIN ten_bang_2 ON ten_bang_1.cot_khoa = ten_bang_2.cot_khoa -- INNER JOIN: chi lay cac dong khop nhau o ca 2 bang
    LEFT JOIN ten_bang_2  ON ten_bang_1.cot_khoa = ten_bang_2.cot_khoa -- LEFT JOIN: lay tat ca bang trai (bang 1) + phan khop o bang phai (khong khop thi NULL)
    RIGHT JOIN ten_bang_2 ON ten_bang_1.cot_khoa = ten_bang_2.cot_khoa -- RIGHT JOIN: lay tat ca bang phai (bang 2) + phan khop o bang trai (khong khop thi NULL)
    FULL JOIN ten_bang_2  ON ten_bang_1.cot_khoa = ten_bang_2.cot_khoa -- FULL JOIN: lay tat ca ca 2 bang (khong khop o ben nao thi ben do NULL)
WHERE dieu_kien_loc_dong_1 
    AND/OR dieu_kien_loc_dong_2
GROUP BY cot_1, cot_2
HAVING dieu_kien_loc_nhom_1 
    AND/OR dieu_kien_loc_nhom_2
ORDER BY 
    cot_1 ASC,              -- ASC: sap xep tang dan (tu nho den lon, A -> Z)
    ten_cot_ket_qua DESC    -- DESC: sap xep giam dan (tu lon den nho, Z -> A)
LIMIT so_dong_muon_lay OFFSET vi_tri_bat_dau;
