#!/usr/bin/env python3
"""
Script kiểm tra tính hợp lệ và chống trùng lặp dữ liệu tài liệu (Docs Validation Tool).
Sử dụng: python3 scripts/validate.py
"""

import glob
import re
import sys
from collections import defaultdict

def validate_documentation():
    print("🔍 Đang kiểm tra tính hợp lệ và trùng lặp liên kết URL trong repository...")
    
    urls = defaultdict(list)
    files_checked = 0
    
    # Quét tất cả các file README.md trong các thư mục con
    readme_files = glob.glob('**/README.md', recursive=True)
    
    for path in readme_files:
        # Bỏ qua root README.md
        if path == 'README.md':
            continue
            
        files_checked += 1
        with open(path, 'r', encoding='utf-8') as f:
            content = f.read()
            
        # Tìm tất cả liên kết URL
        found_urls = re.findall(r'https?://[^\s\)\>\|]+', content)
        for url in set(found_urls):
            urls[url].append(path)
            
    # Kiểm tra liên kết trùng lặp
    duplicates = {url: paths for url, paths in urls.items() if len(paths) > 1}
    
    print(f"📊 Đã kiểm tra: {files_checked} file README.md chuyên môn.")
    print(f"🔗 Tổng số liên kết độc nhất tìm thấy: {len(urls)}")
    
    if duplicates:
        print("\n❌ LỖI: Phát hiện các URL bị lặp lại giữa các thư mục chuyên môn:")
        for url, paths in duplicates.items():
            print(f"  • URL: {url}")
            print(f"    Xuất hiện trong các file: {', '.join(paths)}\n")
        print("👉 Vui lòng xóa bớt URL bị lặp lại sao cho mỗi URL chỉ nằm ở 1 thư mục chuyên môn duy nhất.")
        sys.exit(1)
    else:
        print("\n✅ THÀNH CÔNG: Tất cả các đường dẫn URL là ĐỘC NHẤT và không bị lặp lại!")
        sys.exit(0)

if __name__ == '__main__':
    validate_documentation()
