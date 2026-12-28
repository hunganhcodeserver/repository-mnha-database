# THUC HANH THONG KE VOI R - BAI 1 DEN 4
# BAI 1: THONG KE MO TA
# 1.1. Tao du lieu truc tiep
Tuoi <- c(22,25,21,28,23,26,24,30,22,25,27,21,29,23,26)
ChieuCao <- c(165,172,158,180,168,175,170,182,163,174,177,160,185,167,173)
CanNang <- c(55,68,50,80,62,72,65,85,52,70,75,53,90,60,71)
GioiTinh <- c('Nu','Nam','Nu','Nam','Nu','Nam','Nam','Nam','Nu','Nam','Nam','Nu','Nam','Nu','Nam')
Nganh <- c('KT','CNTT','KT','CNTT','KH','KT','CNTT','KH','KH','CNTT','KT','KH','CNTT','KT','CNTT')
sv <- data.frame(Tuoi=Tuoi, ChieuCao=ChieuCao, CanNang=CanNang, GioiTinh=GioiTinh, Nganh=Nganh)
View(sv)
head(sv, 5)
# 1.2. Doc CSV
write.csv(sv, 'sinhvien.csv', row.names=FALSE)
du_lieu <- read.csv('sinhvien.csv', header=TRUE)
dim(du_lieu)
names(du_lieu)
str(du_lieu)
class(du_lieu)
# 1.3. Bang phan phoi tan so
diem <- c(5,6,7,8,9,10)
tan_so <- c(2,5,10,12,7,4)
bang_ts <- data.frame(Diem=diem, TanSo=tan_so)
print(bang_ts)
tong_f <- sum(tan_so)
trung_binh <- sum(diem*tan_so)/tong_f
cat('Trung binh:', round(trung_binh,2), '\n')
diem_raw <- rep(diem, times=tan_so)
cat('Du lieu tho:', diem_raw, '\n')
cat('Kiem tra:', length(diem_raw), 'quan sat\n')
mean(diem_raw)
median(diem_raw)
sd(diem_raw)
summary(diem_raw)
gio_tren <- c(160,165,170,175,185)
gio_duoi <- c(155,160,165,170,175)
tan_so2 <- c(2,4,5,3,1)
diem_giua <- (gio_duoi+gio_tren)/2
cat('Diem giua:', diem_giua, '\n')
N <- sum(tan_so2)
tb_uoc <- sum(diem_giua*tan_so2)/N
sd_uoc <- sqrt(sum(tan_so2*(diem_giua-tb_uoc)^2)/(N-1))
cat('Trung binh uoc tinh:', round(tb_uoc,2), 'cm\n')
cat('Do lech chuan uoc tinh:', round(sd_uoc,2), 'cm\n')
nhan_lop <- paste0('[',gio_duoi,',',gio_tren,')')
barplot(tan_so2,names.arg=nhan_lop,main='Phan phoi tan so Chieu cao',xlab='Lop chieu cao (cm)',ylab='Tan so',col='steelblue',border='white')
# 1.4. Kiem tra du lieu
sum(is.na(du_lieu))
colSums(is.na(du_lieu))
summary(du_lieu)
sapply(du_lieu,class)
# 2.1. Chuyen doi kieu du lieu
du_lieu$GioiTinh <- factor(du_lieu$GioiTinh,levels=c('Nam','Nu'))
du_lieu$Nganh <- factor(du_lieu$Nganh)
levels(du_lieu$GioiTinh)
nlevels(du_lieu$Nganh)
# 2.2. Du lieu thieu
set.seed(42)
du_lieu_na <- du_lieu
du_lieu_na$CanNang[sample(1:nrow(du_lieu_na),2)] <- NA
du_sach1 <- na.omit(du_lieu_na)
du_sach2 <- du_lieu_na
du_sach2$CanNang[is.na(du_sach2$CanNang)] <- mean(du_lieu_na$CanNang,na.rm=TRUE)
cat('Ban goc:',nrow(du_lieu_na),'hang\n')
cat('Sau na.omit:',nrow(du_sach1),'hang\n')
# 2.3. Ngoai le
detect_outlier <- function(x){
 Q1 <- quantile(x,0.25,na.rm=TRUE)
 Q3 <- quantile(x,0.75,na.rm=TRUE)
 IQR <- Q3-Q1
 x < (Q1-1.5*IQR) | x > (Q3+1.5*IQR)
}
cat('Outlier ChieuCao:',sum(detect_outlier(du_lieu$ChieuCao)),'\n')
cat('Outlier CanNang:',sum(detect_outlier(du_lieu$CanNang)),'\n')
du_lieu[detect_outlier(du_lieu$CanNang),]
# 2.4. Them bien moi
du_lieu$BMI <- du_lieu$CanNang/(du_lieu$ChieuCao/100)^2
du_lieu$BMI <- round(du_lieu$BMI,1)
du_lieu$PhanLoaiBMI <- cut(du_lieu$BMI,breaks=c(0,18.5,24.9,29.9,Inf),labels=c('Thieu can','Binh thuong','Thua can','Beo phi'))
table(du_lieu$PhanLoaiBMI)
# 3.1. Thong ke mo ta
mean(du_lieu$ChieuCao)
median(du_lieu$ChieuCao)
mode_val <- function(x){tab <- table(x); names(tab)[which.max(tab)]}
mode_val(du_lieu$Tuoi)
var(du_lieu$ChieuCao)
sd(du_lieu$ChieuCao)
range(du_lieu$ChieuCao)
diff(range(du_lieu$ChieuCao))
quantile(du_lieu$ChieuCao,c(0.25,0.5,0.75))
IQR(du_lieu$ChieuCao)
summary(du_lieu[,c('Tuoi','ChieuCao','CanNang','BMI')])
# 3.2. Theo nhom
tapply(du_lieu$ChieuCao,du_lieu$GioiTinh,mean)
tapply(du_lieu$CanNang,du_lieu$GioiTinh,mean)
aggregate(cbind(ChieuCao,CanNang,BMI)~GioiTinh,data=du_lieu,FUN=mean)
table(du_lieu$GioiTinh)
table(du_lieu$Nganh,du_lieu$GioiTinh)
# 3.3. Histogram
par(mfrow=c(1,2))
hist(du_lieu$ChieuCao,main='Phan phoi Chieu cao',xlab='Chieu cao (cm)',ylab='Tan so',col='steelblue',border='white',breaks=6)
hist(du_lieu$ChieuCao,freq=FALSE,col='lightblue',main='Mat do Chieu cao')
lines(density(du_lieu$ChieuCao),col='red',lwd=2)
par(mfrow=c(1,1))
# 3.4. Boxplot
boxplot(du_lieu$BMI,main='Phan phoi BMI',ylab='BMI',col='lightgreen',notch=FALSE)
boxplot(ChieuCao~GioiTinh,data=du_lieu,main='Chieu cao theo Gioi tinh',xlab='Gioi tinh',ylab='Chieu cao (cm)',col=c('lightblue','lightpink'))
boxplot(scale(du_lieu[,c('Tuoi','ChieuCao','CanNang')]),main='So sanh phan phoi (chuan hoa)',col=c('#3498db','#e74c3c','#2ecc71'))
# 3.5. Barplot
tan_suat <- table(du_lieu$Nganh)
x <- barplot(tan_suat,main='So sinh vien theo Nganh',xlab='Nganh hoc',ylab='So sinh vien',col=c('#3498db','#e74c3c','#2ecc71'),ylim=c(0,max(tan_suat)+2))
text(x=x,y=tan_suat+0.3,labels=as.character(tan_suat))
bang_cheo <- table(du_lieu$Nganh,du_lieu$GioiTinh)
print(bang_cheo)
barplot(bang_cheo,main='So sinh vien theo Nganh va Gioi tinh',xlab='Gioi tinh',ylab='So sinh vien',beside=TRUE,col=c('#3498db','#e74c3c','#2ecc71'),ylim=c(0,max(bang_cheo)+2),legend.text=rownames(bang_cheo),args.legend=list(x='topright',bty='n'))
barplot(bang_cheo,main='Co cau Nganh theo Gioi tinh',xlab='Gioi tinh',ylab='So sinh vien',beside=FALSE,col=c('#3498db','#e74c3c','#2ecc71'),legend.text=rownames(bang_cheo),args.legend=list(x='topright',bty='n'))
bang_pct <- prop.table(bang_cheo,margin=2)*100
barplot(bang_pct,main='Ty le % Nganh theo Gioi tinh',xlab='Gioi tinh',ylab='Ty le (%)',beside=FALSE,col=c('#3498db','#e74c3c','#2ecc71'),legend.text=rownames(bang_pct),args.legend=list(x='topright',bty='n'))
# 3.6. Scatter plot
plot(du_lieu$ChieuCao,du_lieu$CanNang,main='Bieu do phan tan: Chieu cao - Can nang',xlab='Chieu cao (cm)',ylab='Can nang (kg)',pch=19,col=ifelse(du_lieu$GioiTinh=='Nam','#3498db','#e91e8c'),cex=1.3)
legend('topleft',legend=c('Nam','Nu'),col=c('#3498db','#e91e8c'),pch=19,bty='n')
abline(h=mean(du_lieu$CanNang),col='gray50',lty=2)
abline(v=mean(du_lieu$ChieuCao),col='gray50',lty=2)
# BAI 2: LY THUYET UOC LUONG
set.seed(2024)
n <- 50
gpa <- round(rnorm(n,mean=2.85,sd=0.45),2)
gpa <- pmin(pmax(gpa,1),4)
gio_tu_hoc <- pmax(round(rnorm(n,mean=3.2,sd=1.1),1),0)
co_lam_them <- sample(c(0,1),n,replace=TRUE,prob=c(0.6,0.4))
dung_thu_vien <- sample(c(0,1),n,replace=TRUE,prob=c(0.45,0.55))
sv <- data.frame(GPA=gpa,GioTuHoc=gio_tu_hoc,LamThem=co_lam_them,DungThuVien=dung_thu_vien)
str(sv)
summary(sv)
x_bar <- mean(sv$GPA)
s <- sd(sv$GPA)
n <- nrow(sv)
se <- s/sqrt(n)
cat('n=',n,'x_bar=',x_bar,'s=',s,'se=',se,'\n')
p_hat <- mean(sv$LamThem)
cat('p_hat=',p_hat,'\n')
# 2.1. Khoang tin cay Z
alpha <- 0.05
z <- qnorm(1-alpha/2)
E <- z*s/sqrt(n)
lower_z <- x_bar-E
upper_z <- x_bar+E
cat('KTC Z:',lower_z,upper_z,'\n')
ket_qua <- t.test(sv$GPA,conf.level=0.95)
print(ket_qua)
# 2.2. Mau nho
set.seed(7)
mau_nho <- sv$GPA[sample(1:50,12)]
n2 <- length(mau_nho)
xb2 <- mean(mau_nho)
s2 <- sd(mau_nho)
alpha2 <- 0.05
t_cv <- qt(1-alpha2/2,df=n2-1)
E2 <- t_cv*s2/sqrt(n2)
cat('KTC t:',xb2-E2,xb2+E2,'\n')
t.test(mau_nho,conf.level=0.95)
# 3. Uoc luong ti le
so_lam_them <- sum(sv$LamThem)
n_p <- nrow(sv)
p_hat <- so_lam_them/n_p
dk1 <- n_p*p_hat
dk2 <- n_p*(1-p_hat)
cat('Dieu kien:',dk1>=5 && dk2>=5,'\n')
z_p <- qnorm(0.975)
se_p <- sqrt(p_hat*(1-p_hat)/n_p)
E_p <- z_p*se_p
cat('KTC:',p_hat-E_p,p_hat+E_p,'\n')
ket_qua_p <- prop.test(x=so_lam_them,n=n_p,conf.level=0.95,correct=FALSE)
print(ket_qua_p)
ktc_p <- ket_qua_p$conf.int
ktc_tile <- function(x,n,conf=0.95,ten='Ti le'){
 p_h <- x/n
 z_v <- qnorm(1-(1-conf)/2)
 se_v <- sqrt(p_h*(1-p_h)/n)
 E_v <- z_v*se_v
 cat(ten,':',p_h,'KTC:',p_h-E_v,p_h+E_v,'\n')
}
ktc_tile(sum(sv$LamThem),nrow(sv),ten='Sinh vien lam them')
ktc_tile(sum(sv$DungThuVien),nrow(sv),ten='Sinh vien dung thu vien')
# 4. Co mau toi thieu
E_mu <- 0.1
conf_mu <- 0.95
z_mu <- qnorm(1-(1-conf_mu)/2)
sigma_uc <- s
n_min_mu <- ceiling((z_mu*sigma_uc/E_mu)^2)
cat('Co mau toi thieu:',n_min_mu,'\n')
E_vals <- seq(0.05,0.25,by=0.05)
n_vals <- ceiling((z_mu*sigma_uc/E_vals)^2)
print(data.frame(E=E_vals,n_toi_thieu=n_vals))
E_p2 <- 0.08
conf_p <- 0.95
z_p2 <- qnorm(1-(1-conf_p)/2)
p_uoc <- p_hat
n_min_A <- ceiling((z_p2/E_p2)^2*p_uoc*(1-p_uoc))
n_min_B <- ceiling((z_p2/E_p2)^2*0.5*0.5)
cat('TH A:',n_min_A,'TH B:',n_min_B,'\n')
# BAI 3: KIEM DINH GIA THUYET
set.seed(2024)
n <- 60
nhomA <- pmin(pmax(round(rnorm(30,mean=72,sd=10)),40),100)
nhomB <- pmin(pmax(round(rnorm(30,mean=66,sd=12)),40),100)
diem_truoc <- pmin(pmax(round(rnorm(n,mean=65,sd=10)),40),100)
cai_thien <- round(rnorm(n,mean=5,sd=6))
diem_sau <- pmin(pmax(diem_truoc+cai_thien,40),100)
tai_lieu <- sample(c(0,1),n,replace=TRUE,prob=c(0.45,0.55))
sv <- data.frame(NhomHD=c(rep('HuongDan',30),rep('TuHoc',30)),Diem=c(nhomA,nhomB),DiemTruoc=diem_truoc,DiemSau=diem_sau,TaiLieu=tai_lieu)
str(sv)
summary(sv)
# 1. Kiem dinh trung binh 1 mau
mu0 <- 70
alpha <- 0.05
x_bar <- mean(sv$Diem)
s_val <- sd(sv$Diem)
n_val <- nrow(sv)
cat('x_bar=',x_bar,'s=',s_val,'n=',n_val,'\n')
ket_qua1 <- t.test(sv$Diem,mu=mu0,alternative='two.sided')
print(ket_qua1)
ket_qua1b <- t.test(sv$Diem,mu=70,alternative='less')
print(ket_qua1b)
ket_qua1$statistic
ket_qua1$p.value
ket_qua1$conf.int
ket_qua1$estimate
if(ket_qua1$p.value<alpha) cat('Bac bo H0\n') else cat('Chua du bang chung bac bo H0\n')
# 2. Hai mau doc lap
nhom_hd <- sv$Diem[sv$NhomHD=='HuongDan']
nhom_th <- sv$Diem[sv$NhomHD=='TuHoc']
cat('HuongDan:',length(nhom_hd),mean(nhom_hd),sd(nhom_hd),'\n')
cat('TuHoc:',length(nhom_th),mean(nhom_th),sd(nhom_th),'\n')
f_test <- var.test(nhom_hd,nhom_th)
print(f_test)
var_equal <- f_test$p.value>=0.05
ket_qua2 <- t.test(nhom_hd,nhom_th,alternative='two.sided',var.equal=var_equal,conf.level=0.95)
print(ket_qua2)
boxplot(Diem~NhomHD,data=sv,main='So sanh diem thi theo nhom hoc',xlab='Nhom',ylab='Diem thi',col=c('#3498db','#e74c3c'),notch=FALSE)
tb_nhom <- tapply(sv$Diem,sv$NhomHD,mean)
points(1:2,tb_nhom,pch=18,col='black',cex=1.5)
legend('topright',legend='Trung binh',pch=18,col='black',bty='n')
# 3. Paired t-test
d <- sv$DiemSau-sv$DiemTruoc
cat('d_bar=',mean(d),'s_d=',sd(d),'n=',length(d),'\n')
ket_qua3 <- t.test(sv$DiemSau,sv$DiemTruoc,paired=TRUE,alternative='greater',conf.level=0.95)
print(ket_qua3)
t.test(d,mu=0,alternative='greater')
hist(d,main='Phan phoi hieu diem',xlab='Diem sau - truoc',col='lightblue',border='white')
abline(v=0,col='red',lwd=2,lty=2)
abline(v=mean(d),col='blue',lwd=2)
# 4. Ti le 1 mau
p0 <- 0.50
k <- sum(sv$TaiLieu)
n <- nrow(sv)
p_hat <- k/n
cat('n*p0=',n*p0,'n*(1-p0)=',n*(1-p0),'p_hat=',p_hat,'\n')
ket_qua4a <- prop.test(x=k,n=n,p=p0,alternative='two.sided',correct=FALSE)
print(ket_qua4a)
# 5. Ti le 2 mau
k_hd <- sum(sv$TaiLieu[sv$NhomHD=='HuongDan'])
k_th <- sum(sv$TaiLieu[sv$NhomHD=='TuHoc'])
n_hd <- sum(sv$NhomHD=='HuongDan')
n_th <- sum(sv$NhomHD=='TuHoc')
ket_qua4b <- prop.test(x=c(k_hd,k_th),n=c(n_hd,n_th),alternative='two.sided',correct=FALSE)
print(ket_qua4b)
ktc_hieu <- ket_qua4b$conf.int
cat('KTC 95% hieu p1-p2:',ktc_hieu,'\n')
# BAI 4: TUONG QUAN VA HOI QUY
# Chuan bi
if(!requireNamespace('corrplot',quietly=TRUE)) install.packages('corrplot')
library(corrplot)
data(mtcars)
du_lieu <- mtcars[,c('mpg','hp','wt','disp','drat')]
str(du_lieu)
summary(du_lieu)
# 1.1. Scatter plot
plot(mtcars$hp,mtcars$mpg,main='Tieu hao nhien lieu vs Ma luc',xlab='Ma luc (hp)',ylab='Tieu hao (mpg)',pch=19,col='#2980b9',cex=1.2)
pairs(du_lieu,main='Ma tran Scatter Plot',pch=19,col='#2980b9',lower.panel=panel.smooth,upper.panel=function(x,y,...){
 r <- round(cor(x,y),2)
 par(usr=c(0,1,0,1))
 text(0.5,0.5,paste0('r = ',r),cex=1.4,font=ifelse(abs(r)>0.5,2,1),col=ifelse(r>0,'#2980b9','#e74c3c'))
})
# 1.2. Ma tran tuong quan
ma_tran_r <- cor(du_lieu,method='pearson')
round(ma_tran_r,3)
corrplot(ma_tran_r,method='color',type='upper',addCoef.col='black',tl.col='black',tl.srt=45,col=colorRampPalette(c('#e74c3c','white','#2980b9'))(200),title='Ma tran Tuong quan Pearson',mar=c(0,0,1,0))
# 1.3. Kiem dinh tuong quan
kiem_dinh_r <- cor.test(mtcars$hp,mtcars$mpg,method='pearson',alternative='two.sided')
print(kiem_dinh_r)
cat('r=',round(kiem_dinh_r$estimate,4),'t=',round(kiem_dinh_r$statistic,4),'p=',round(kiem_dinh_r$p.value,6),'\n')
cat('KTC 95% cho rho:',kiem_dinh_r$conf.int,'\n')
bien <- names(du_lieu)
for(i in 1:(length(bien)-1)){
 for(j in (i+1):length(bien)){
  r_ij <- cor.test(du_lieu[[i]],du_lieu[[j]])
  sig <- ifelse(r_ij$p.value<0.05,'*',' ')
  cat(sprintf('%-6s vs %-6s: r=%6.3f p=%7.4f %s\n',bien[i],bien[j],r_ij$estimate,r_ij$p.value,sig))
 }
}
# 2. Hoi quy don
mo_hinh1 <- lm(mpg~hp,data=mtcars)
summary(mo_hinh1)
coef(mo_hinh1)
confint(mo_hinh1)
b0 <- coef(mo_hinh1)[1]
b1 <- coef(mo_hinh1)[2]
R2 <- summary(mo_hinh1)$r.squared
R2_adj <- summary(mo_hinh1)$adj.r.squared
cat('Phuong trinh: mpg =',b0,'+',b1,'* hp\n')
cat('R2=',R2,'R2 dieu chinh=',R2_adj,'\n')
# 2.3. Duong hoi quy va khoang tin cay
plot(mtcars$hp,mtcars$mpg,main=paste0('mpg = ',round(b0,2),' + ',round(b1,3),'*hp'),xlab='Ma luc (hp)',ylab='Tieu hao (mpg)',pch=19,col='#2980b9')
abline(mo_hinh1,col='#e74c3c',lwd=2)
hp_seq <- seq(min(mtcars$hp),max(mtcars$hp),length=100)
newdata <- data.frame(hp=hp_seq)
ktc_tb <- predict(mo_hinh1,newdata,interval='confidence')
ktc_db <- predict(mo_hinh1,newdata,interval='prediction')
lines(hp_seq,ktc_tb[,'lwr'],col='#e74c3c',lty=2)
lines(hp_seq,ktc_tb[,'upr'],col='#e74c3c',lty=2)
lines(hp_seq,ktc_db[,'lwr'],col='#95a5a6',lty=3)
lines(hp_seq,ktc_db[,'upr'],col='#95a5a6',lty=3)
legend('topright',legend=c('Hoi quy','KTC trung binh','KTC du bao'),col=c('#e74c3c','#e74c3c','#95a5a6'),lty=c(1,2,3),lwd=2,bty='n')
# 2.4. Du bao
xe_moi <- data.frame(hp=150)
predict(mo_hinh1,xe_moi,interval='confidence',level=0.95)
predict(mo_hinh1,xe_moi,interval='prediction',level=0.95)
# 3. Kiem tra gia dinh
par(mfrow=c(2,2))
plot(mo_hinh1)
par(mfrow=c(1,1))
phan_du <- residuals(mo_hinh1)
qqnorm(phan_du,main='Q-Q Plot Phan du',xlab='Phan vi ly thuyet',ylab='Phan vi quan sat',pch=19,col='#2980b9')
qqline(phan_du,col='red',lwd=2)
sw_test <- shapiro.test(phan_du)
print(sw_test)
# 4. Hoi quy boi
mo_hinh2 <- lm(mpg~hp+wt,data=mtcars)
mo_hinh3 <- lm(mpg~hp+wt+disp,data=mtcars)
for(m in list(mo_hinh1,mo_hinh2,mo_hinh3)){
 cat('R2=',summary(m)$r.squared,'R2_adj=',summary(m)$adj.r.squared,'\n')
}
summary(mo_hinh2)
summary(mo_hinh3)
par(mfrow=c(2,2))
plot(mo_hinh2)
par(mfrow=c(1,1))
shapiro.test(residuals(mo_hinh2))
xe_moi2 <- data.frame(hp=150,wt=3.0)
predict(mo_hinh2,xe_moi2,interval='prediction',level=0.95)
