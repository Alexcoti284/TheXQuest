FROM nginx:alpine
EXPOSE 80
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY . /usr/share/nginx/html
# El juego (.wasm) baja de 35 MB a unos 8 MB comprimido
RUN cd /usr/share/nginx/html && rm -f nginx.conf Dockerfile .gdignore .dockerignore \
 && find . -type f \( -name '*.wasm' -o -name '*.js' -o -name '*.css' -o -name '*.html' \) -exec gzip -9 -k {} +
