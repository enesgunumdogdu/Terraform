# Terraform Docker Projesi

## Terraform Yapılandırmasını Test Etme, Uygulama ve Log Okuma

### Terraform Komutları

Bu komut, sistemin dağıtım bilgilerini gösterir. Örneğin, Debian veya Ubuntu gibi bir dağıtım kullanıyorsanız, sonraki adımlarda belirtilen komutları uygulayabilirsiniz.

### Terraform'u İndirin ve Kurun

Sisteminizin işletim sistemi sürümüne göre uygun Terraform kurulum yöntemini seçebilirsiniz:

#### Debian/Ubuntu için:
Eğer sisteminiz Debian veya Ubuntu tabanlıysa, HashiCorp'un resmi repository'sinden Terraform'u yüklemek için aşağıdaki komutları izleyebilirsiniz:

```bash
# GPG anahtarını ekleyin
wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg

# HashiCorp repository'sini ekleyin
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list

# Paket listelerini güncelleyin ve Terraform'u yükleyin
sudo apt update && sudo apt install terraform

# Kurulumu doğrulamak için Terraform sürümünü kontrol edin
terraform -version
```

### Terraform Yapılandırmasını Test Etme ve Uygulama

Oluşturduğunuz yapılandırmayı test etmek ve uygulamak için aşağıdaki adımları izleyin:

#### 1. Terraform Init
Sağlayıcıları indirmek ve ortamı hazırlamak için:
```bash
terraform init
```

#### 2. Terraform Plan
Yapılandırmayı kontrol etmek ve uygulanacak değişiklikleri görmek için:
```bash
terraform plan
```

#### 3. Terraform Apply
Yapılandırmayı uygulamak ve kaynakları oluşturmak için:
```bash
terraform apply
```

Bu komutları çalıştırdıktan sonra, nginx ve busybox konteynerlarının aynı Docker ağı üzerinde çalıştığını ve nginx'in volume grubunu kullandığını doğrulayabilirsiniz.

## Logları Okuma

Konteyner logları, Docker'ın sağladığı komutlar aracılığıyla kolayca okunabilir. Docker konteynerlarının loglarını okumak için aşağıdaki komutları kullanabilirsiniz:

### Nginx Konteynerı Loglarını Okuma:
Nginx konteynerının loglarını görmek için docker logs komutunu kullanabilirsiniz. Bu, konteynerın çıktısını terminalde gösterir.

```bash
docker logs nginx-container
```

### Log Dosyalarını İzleme:
Logların sürekli güncellenmesini izlemek için -f (follow) parametresi kullanılabilir:

```bash
docker logs -f nginx-container
```

### Konteyner Loglarının Boyutunu ve Yönetimini Kontrol Etme:
Log dosyalarının boyutunu ve sayısını ayarladığınız şekilde Docker, logları belirtilen kurallara göre yönetir. Örneğin, max_size 10 MB olarak ayarlandığında, log dosyası 10 MB'a ulaştığında yeni bir dosya oluşturulacaktır.

## Test Etme

### Konteyner Ağı Testi:
Busybox konteynerından nginx konteynerına bir curl komutuyla bağlanarak iletişimi test edin:

```bash
docker exec -it busybox-container sh -c "curl http://nginx-container"
```

### Volume Testi:
Nginx konteynerının volume klasörüne dosya ekleyin ve web sunucusunda görüntüleyin:

```bash
echo "Hello, Terraform!" > /var/lib/docker/volumes/nginx_data/_data/index.html
curl http://localhost:8080
```

Sonuç olarak, nginx konteynerının volume'a yazılan içeriği sunabileceğini ve busybox konteynerının nginx ile ağ üzerinden iletişim kurabildiğini doğrulamış olacaksınız.