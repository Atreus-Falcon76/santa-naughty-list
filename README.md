# Buzón mágico de Santa
1. Crea un proyecto en supabase.com. En Authentication > Users crea un usuario con correo y contraseña, confirmado. Copia su UUID. Desactiva el registro público en Authentication.
2. Sustituye el UUID de ceros en setup.sql por el UUID del administrador. Ejecuta el SQL una sola vez en SQL Editor.
3. En config.js sustituye la URL y la clave publicable (o anon legacy) por las de tu proyecto. Nunca uses service_role ni una clave secreta.
4. Para probar, ejecuta `python -m http.server 8000` desde esta carpeta y abre http://localhost:8000. Envía una carta y comprueba admin.html en otra pestaña. Comprueba también que sin sesión no puedes leer cartas.
5. Sube la carpeta descomprimida a https://app.netlify.com/drop. Comparte la URL pública con tus cinco invitados. Accede a /admin.html con tu usuario privado.

La página de envío es pública y cualquiera con el enlace puede enviar. No tiene CAPTCHA ni límite de frecuencia; para una prueba pequeña es suficiente, pero no para difusión abierta. No se solicitan datos de contacto. Borra las cartas cuando ya no sean necesarias desde el panel de Supabase. El panel web es de solo lectura. Requiere internet para Supabase y el CDN. No se ha probado contra un proyecto Supabase real.
