InsertSort

* Dãy đầu:
Vị trí: 0, 1, 2, 3, 4, 5, 6, 7, 8, 9
Dãy: 65, 12 (key), 75, 76, 86, 23, 65, 24, 57, 38

* Lần lặp 1: key = 12; 65 > 12 --> dịch 65 sang phải && chèn 12 vào vị trí 0
Dãy: 12 (x), 65, 75 (key), 76, 86, 23, 65, 24, 57, 38

* Lần lặp 2: key = 75 --> giữ nguyên
Dãy: 12, 65, 75 (x), 76 (key), 86, 23, 65, 24, 57, 38   [SỬA 1]

* Lần lặp 3: key = 76 --> giữ nguyên
Dãy: 12, 65, 75, 76 (x), 86 (key), 23, 65, 24, 57, 38   [SỬA 1]

* Lần lặp 4: key = 86 --> giữ nguyên
Dãy: 12, 65, 75, 76, 86 (x), 23 (key), 65, 24, 57, 38   [SỬA 2]

* Lần lặp 5: key = 23     So sánh:    86 > 23 --> dịch 86 sang phải
                                      76 > 23 --> dịch 76 sang phải
                                      75 > 23 --> dịch 75 sang phải
                                      65 > 23 --> dịch 65 sang phải
                                      12 < 23 --> [chèn 23 vào vị trí 1]
Dãy: 12, 23 (x), 65, 75, 76, 86, 65 (key), 24, 57, 38   [SỬA 3]

* Lần lặp 6: key = 65     So sánh:    86 > 65 --> dịch 86 sang phải
                                      76 > 65 --> dịch 76 sang phải
                                      75 > 65 --> dịch 75 sang phải   [SỬA 4]
                                      65 = 65 --> [dừng, chèn 65 vào vị trí 3]
Dãy: 12, 23, 65, 65 (x), 75, 76, 86, 24 (key), 57, 38   [SỬA 5]

* Lần lặp 7: key = 24     So sánh:    86 > 24 --> dịch 86 sang phải
                                      76 > 24 --> dịch 76 sang phải
                                      75 > 24 --> dịch 75 sang phải
                                      65 > 24 --> dịch 65 sang phải
                                      65 > 24 --> dịch 65 sang phải
                                      23 < 24 --> [chèn 24 vào vị trí 2]
Dãy: 12, 23, 24 (x), 65, 65, 75, 76, 86, 57 (key), 38

* Lần lặp 8: key = 57     [SỬA 6]
                          So sánh:    86 > 57 --> dịch 86 sang phải
                                      76 > 57 --> dịch 76 sang phải
                                      75 > 57 --> dịch 75 sang phải
                                      65 > 57 --> dịch 65 sang phải
                                      65 > 57 --> dịch 65 sang phải
                                      24 < 57 --> [chèn 57 vào vị trí 3]
Dãy: 12, 23, 24, 57 (x), 65, 65, 75, 76, 86, 38 (key)   [SỬA 5]

* Lần lặp 9: key = 38     [SỬA 6]
                          So sánh:    86 > 38 --> dịch 86 sang phải
                                      76 > 38 --> dịch 76 sang phải
                                      75 > 38 --> dịch 75 sang phải
                                      65 > 38 --> dịch 65 sang phải
                                      65 > 38 --> dịch 65 sang phải
                                      57 > 38 --> dịch 57 sang phải
                                      24 < 38 --> [chèn 38 vào vị trí 3]   [SỬA 7]
Dãy: 12, 23, 24, 38 (x), 57, 65, 65, 75, 76, 86   [SỬA 5]

==> Kết quả dãy sau khi sắp xếp: 12, 23, 24, 38, 57, 65, 65, 75, 76, 86   [SỬA 8]


