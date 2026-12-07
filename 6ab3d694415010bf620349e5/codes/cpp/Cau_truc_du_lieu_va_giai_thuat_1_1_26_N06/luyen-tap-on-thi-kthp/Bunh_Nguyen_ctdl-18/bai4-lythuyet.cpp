* Ý tưởng:
    +) Biến mảng thành đống cực đại: giá trị mỗi nút cha lớn hơn hoặc bằng giá trị mỗi nút con
            => Khi đấy, phần tử lớn nhất nằm ở đầu mảng
    +) Hoán đổi phần tử đầu mảng với phần tử cuối của đoạn đang xét để đưa phần tử lớn nhất về đúng vị trí
    +) Loại phần tử cuối được sắp xếp ra khỏi phạm vi đống, sau đó vui lại đống để phần tử lớn nhất của phần còn lại được đưa lên đầu
    +) Tiếp tục thực hiện cho đến khi toàn bộ mảng được sắp xếp