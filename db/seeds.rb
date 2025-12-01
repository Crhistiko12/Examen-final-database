# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "🌱 Iniciando seeds..."

# Limpiar datos existentes
puts "Limpiando datos existentes..."
Article.destroy_all
User.destroy_all

# Crear usuarios con diferentes roles
puts "Creando usuarios..."

admin = User.create!(
  email: 'admin@example.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: :admin
)
puts "✓ Admin creado: #{admin.email}"

moderator = User.create!(
  email: 'mod@example.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: :moderator
)
puts "✓ Moderador creado: #{moderator.email}"

user1 = User.create!(
  email: 'user@example.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: :user
)
puts "✓ Usuario creado: #{user1.email}"

user2 = User.create!(
  email: 'maria@example.com',
  password: 'password123',
  password_confirmation: 'password123',
  role: :user
)
puts "✓ Usuario creado: #{user2.email}"

# Crear artículos de ejemplo
puts "\nCreando artículos..."

Article.create!(
  title: 'Bienvenido a nuestro Blog',
  content: 'Este es el primer artículo de nuestro blog. Aquí compartiremos contenido interesante sobre tecnología, programación y desarrollo web.

Rails es un framework increíble que permite crear aplicaciones web de manera eficiente y elegante. Con características como Active Record, Action View y Action Controller, podemos construir aplicaciones robustas rápidamente.

¡Esperamos que disfrutes del contenido!',
  user: admin
)

Article.create!(
  title: 'Introducción a Ruby on Rails',
  content: 'Ruby on Rails es un framework de desarrollo web escrito en el lenguaje de programación Ruby. Fue creado por David Heinemeier Hansson y sigue la filosofía de "Convención sobre Configuración" y "No te repitas" (DRY).

Características principales:
- MVC (Modelo-Vista-Controlador)
- Active Record para ORM
- Migraciones de base de datos
- Gemas para extender funcionalidad
- Comunidad activa y amigable

Es ideal para construir aplicaciones web modernas de manera rápida y eficiente.',
  user: moderator
)

Article.create!(
  title: 'Autenticación con Devise',
  content: 'Devise es una de las gemas más populares para manejar autenticación en aplicaciones Rails. Proporciona una solución completa y flexible para:

- Registro de usuarios
- Inicio y cierre de sesión
- Recuperación de contraseñas
- Confirmación de email
- Bloqueo de cuentas

Su configuración es muy sencilla y se integra perfectamente con Rails. Solo necesitas agregar la gema, ejecutar el generador y personalizar según tus necesidades.',
  user: user1
)

Article.create!(
  title: 'Autorización con CanCanCan',
  content: 'CanCanCan es una gema de autorización para Ruby on Rails que te permite definir permisos de una manera clara y centralizada.

Con CanCanCan puedes:
- Definir habilidades en un solo archivo (ability.rb)
- Verificar permisos en controladores y vistas
- Manejar diferentes roles de usuario
- Crear reglas complejas de autorización

Es muy útil cuando necesitas control granular sobre quién puede hacer qué en tu aplicación.',
  user: user2
)

Article.create!(
  title: 'Best Practices en Rails',
  content: 'Aquí algunas mejores prácticas al desarrollar con Rails:

1. Mantén los controladores delgados y los modelos gordos
2. Usa scopes en los modelos para queries comunes
3. Implementa validaciones a nivel de modelo
4. Escribe tests para tu código
5. Usa migraciones para cambios en la base de datos
6. Aprovecha las convenciones de Rails
7. Mantén tu código DRY (Don\'t Repeat Yourself)
8. Usa concerns para código compartido

Seguir estas prácticas te ayudará a mantener tu código limpio, mantenible y escalable.',
  user: admin
)

Article.create!(
  title: 'PostgreSQL vs MySQL',
  content: 'PostgreSQL y MySQL son dos de los sistemas de gestión de bases de datos relacionales más populares. Aquí algunas diferencias clave:

PostgreSQL:
- Cumplimiento estricto de estándares SQL
- Soporte avanzado para tipos de datos (JSON, arrays, etc.)
- Mejor para consultas complejas
- Excelente integridad de datos

MySQL:
- Más rápido para operaciones simples de lectura
- Más popular en hosting compartido
- Más fácil de aprender para principiantes

Para aplicaciones Rails modernas, PostgreSQL suele ser la opción recomendada.',
  user: moderator
)

puts "\n✓ #{Article.count} artículos creados"

puts "\n🎉 Seeds completados exitosamente!"
puts "\n📝 Credenciales de acceso:"
puts "   Admin:     admin@example.com / password123"
puts "   Moderador: mod@example.com / password123"
puts "   Usuario:   user@example.com / password123"
puts "   Usuario:   maria@example.com / password123"
