# الخطوة 1: اختيار الصورة الأساسية التي تحتوي على CUDA Toolkit
# نختار صورة رسمية من NVIDIA تحتوي على نسخة حديثة من CUDA (مثل 12.1) وبيئة تطوير كاملة (devel).
# هذا يضمن توافق numba مع كرت الشاشة.
# ubuntu22.04 هو نظام تشغيل حديث ومستقر.
FROM nvidia/cuda:12.1.1-devel-ubuntu22.04

# الخطوة 2: إعداد متغيرات البيئة لمنع المشاكل أثناء التثبيت
ENV PYTHONUNBUFFERED=1
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Etc/UTC

# الخطوة 3: تثبيت Python و pip وأدوات أساسية أخرى
# نقوم بتحديث قائمة الحزم ثم تثبيت python3 و python3-pip.
# بعدها نقوم بتنظيف ذاكرة التخزين المؤقت لتقليل حجم الصورة النهائية.
RUN apt-get update && \
    apt-get install -y python3 python3-pip git wget && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# الخطوة 4: تحديد مجلد العمل داخل الحاوية
WORKDIR /app

# الخطوة 5: نسخ ملف المتطلبات وتثبيت مكتبات Python
# ننسخ ملف requirements.txt أولاً للاستفادة من التخزين المؤقت لـ Docker.
# إذا لم يتغير هذا الملف، لن يتم إعادة تشغيل هذه الخطوة عند بناء الصورة مرة أخرى.
COPY requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt

# الخطوة 6: نسخ الكود الخاص بالتطبيق إلى الحاوية
# ننسخ كل الملفات الموجودة في المجلد الحالي (بما في ذلك ملف البايثون) إلى مجلد العمل /app.
COPY . .

# الخطوة 7: تحديد الأمر الذي سيتم تشغيله عند بدء تشغيل الحاوية
# سيقوم هذا الأمر بتشغيل السكريبت الخاص بك باستخدام python3.
CMD ["python3", "autolykos_v2_b200_working.py"]