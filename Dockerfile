#Base Image
FROM python:3.7

#Working Directory
WORKDIR /app

#copy
COPY . /app

RUN pip3 install --upgrade pip \
    && pip3 install --no-cache-dir --default-timeout=100 -r requirements.txt


#Expose Port
EXPOSE 8501

CMD ["streamlit","run","app.py"]


#command to build docker build -t yaswanth104/laptopprice .
#command to run docker run -p 8501:8501 yaswanth104/laptopprice     firstone is our port and second one is docker port