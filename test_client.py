import requests
import json

def test_api():
    # Contoh skrip untuk menguji API deteksi volume sampah
    url = 'http://localhost:5000/detect-volume'
    
    # Ganti dengan path ke gambar uji Anda
    image_path = 'test_image.jpg'
    
    with open(image_path, 'rb') as image_file:
        files = {'image': image_file}
        # Opsi: kirim juga dimensi kontainer
        data = {
            'container_width': 640,  # dalam piksel
            'container_height': 480, # dalam piksel
            'container_depth': 300   # dalam piksel
        }
        
        response = requests.post(url, files=files, data=data)
        
        if response.status_code == 200:
            result = response.json()
            print("Hasil deteksi volume sampah:")
            print(json.dumps(result, indent=2))
        else:
            print(f"Error: {response.status_code}")
            print(response.text)

if __name__ == "__main__":
    test_api()