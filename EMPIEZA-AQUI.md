# 👋 Empieza aquí

¡Hola! Esteban te preparó esto para que tu computadora tenga un asistente súper inteligente
que vive en ella y te ayuda con lo que necesites. Esta guía te lleva de la mano, paso a paso,
desde cero. **No necesitas saber nada de antes.** Tómate tu tiempo. Si algo se atora, al final
hay una sección de "si algo se rompe".

> Todo esto toma como 30–40 minutos la primera vez. Solo se hace **una vez**.

---

## Antes de empezar: dos cositas que conviene saber

1. **Esto NO es la app de Claude que ya tienes.** La app es un chat. Lo que vamos a instalar se
   llama **Claude Code** y vive en algo llamado "la terminal". Es el mismo Claude, pero puede
   hacer cosas en tu computadora (leer tus notas, ver tu pantalla, usar el navegador).
2. **La "terminal" es una ventanita donde escribes comandos y das Enter.** Da un poco de miedo al
   principio, pero solo vas a copiar y pegar. Mini-truco: para pegar en la terminal se usa
   **clic derecho** o **Ctrl+Shift+V** (no siempre funciona Ctrl+V).

Puedes escribirle a Claude **en español** siempre. Te responde en español aunque los menús estén
en inglés.

---

## El orden (hazlo de arriba hacia abajo)

Vamos a instalar 4 programas y crear 1 cuenta. En este orden:

1. Node.js  →  2. Git  →  3. Claude Code  →  4. Warp  →  5. Cuenta de GitHub

---

## Paso 1 — Instala Node.js

Node es un motorcito que necesita el navegador automático (lo verás más adelante).

1. Entra a **https://nodejs.org**
2. Descarga el botón que dice **"LTS"** (es la versión estable).
3. Abre el archivo descargado y dale **Siguiente / Next** a todo, sin cambiar nada.

✅ Listo. (Lo comprobaremos más adelante.)

---

## Paso 2 — Instala Git

Git ayuda a que todo se mantenga actualizado solo.

1. Entra a **https://git-scm.com/download/win**
2. Descarga **"64-bit Git for Windows Setup"**.
3. Ábrelo y dale **Next** a todo (los valores que vienen por defecto están bien).

✅ Listo.

---

## Paso 3 — Instala Claude Code (el asistente)

1. Abre el menú de inicio de Windows y escribe **PowerShell**.
2. Abre **"Windows PowerShell"** (el normal, NO el que dice "x86").
3. Copia y pega esta línea, y dale **Enter**:

   ```powershell
   irm https://claude.ai/install.ps1 | iex
   ```

4. Espera a que termine (un par de minutos).
5. **Cierra esa ventana de PowerShell y abre una nueva** (importante).
6. Para comprobar que quedó, pega esto y Enter:

   ```powershell
   claude --version
   ```

   Si te muestra un número (por ejemplo `2.x.x`), ¡quedó! 🎉

   > ¿Salió un mensajito raro tipo "Get an app to open this claude link"? Ciérralo y vuelve a
   > correr el comando del punto 3. Si sigue, es porque faltó el Paso 2 (Git) — instálalo y repite.

### Inicia sesión con tu cuenta de Claude

1. En PowerShell escribe y Enter:

   ```powershell
   claude
   ```

2. Se abrirá tu navegador. **Inicia sesión con la misma cuenta de Claude que ya usas** en la app.
3. Cuando te pregunte, elige tu **suscripción** (Pro/Max). **No necesitas ninguna "API key".**
4. Vuelve a la terminal: ya quedó conectado. Para salir del chat de Claude puedes escribir `/exit`.

---

## Paso 4 — Instala Warp (para tener varias ventanas de Claude)

Warp es una terminal más bonita y fácil. Te deja abrir **varias sesiones de Claude a la vez**.

1. Entra a **https://www.warp.dev** y descarga la versión de **Windows** (elige **x64**).
2. Instálalo (Siguiente a todo). **No necesitas crear cuenta** para usarlo.
3. Ábrelo. Por dentro funciona igual que PowerShell.

Atajos útiles dentro de Warp:
- **Ctrl+Shift+T** → nueva pestaña (otra sesión)
- **Ctrl+Shift+D** → dividir la pantalla a la derecha (dos sesiones lado a lado)
- En cualquier pestaña escribe `claude` para abrir tu asistente.

> ¿Warp te da problemas? No pasa nada: puedes usar **Windows Terminal** (ya viene en Windows) y
> funciona igual. Abre el menú de inicio, escribe "Terminal", y ahí corres `claude`.

---

## Paso 5 — Instala el rig de Esteban (tus comandos + el navegador)

Esto le agrega a tu Claude unos poderes extra: guardar dónde quedaste, ver tu pantalla, y un
navegador de internet.

1. En Warp (o PowerShell), pega estas dos líneas, una por una, dando Enter:

   ```powershell
   claude plugin marketplace add estebanivar3-dot/nenes-rig
   claude plugin install nenes-rig@nenes
   ```

2. Dile a tu Claude dónde están tus notas de Obsidian. Lo más fácil: **pregúntale a tu Claude**
   abriendo `claude` y escribiendo:

   > "Ayúdame a configurar mi vault: la ruta de mi vault de Obsidian es ____. Pon la variable
   > HER_VAULT con esa ruta."

   (Si prefieres hacerlo tú, en PowerShell: `setx HER_VAULT "C:\ruta\a\tu\vault"` y luego abre una
   ventana nueva.)

3. Cierra y vuelve a abrir Warp para que todo cargue.

✅ Cuando abras `claude`, deberías ver arriba un saludo de "Nenes Rig". ¡Eso significa que funciona!

### Tu navegador automático (Playwright)

El rig ya trae un navegador para que tu Claude pueda entrar a páginas de internet por ti. **La
primera vez** que lo uses, se descarga solito (tarda 1–3 minutos). No tienes que hacer nada
especial — solo pídeselo a Claude, por ejemplo:

> "Abre google.com y dime qué ves."

> 🔒 Ojo: cuando Claude usa el navegador, lo que ve en la página viaja a los servidores de Claude.
> Úsalo para cosas normales, no para páginas con datos muy privados (como tu banco).

---

## Paso 6 — Crea tu cuenta de GitHub y conéctala

GitHub es como una nube para guardar y compartir proyectos. La vas a necesitar para varias cosas.

### Crear la cuenta
1. Entra a **https://github.com/signup**
2. Escribe tu **correo** → Continue.
3. Crea una **contraseña** → Continue.
4. Elige un **nombre de usuario** (único; algo como tu-nombre-apellido) → Continue.
5. Resuelve el **rompecabezas** que te muestran (para probar que eres humana).
6. GitHub te manda un **código por correo** → escríbelo. ¡Cuenta creada!
7. Si te ofrece el plan gratis (Free), ese está perfecto.

> Te va a pedir activar **2FA** (verificación en dos pasos). Hazlo: instala en tu teléfono una app
> como **Google Authenticator** o **Microsoft Authenticator**, y sigue los pasos. Es para proteger
> tu cuenta. Guarda los "códigos de respaldo" que te dé.

### Conectar GitHub a la terminal (GitHub CLI)
1. En PowerShell pega:

   ```powershell
   winget install --id GitHub.cli
   ```

2. **Cierra PowerShell y abre una ventana nueva.**
3. Pega y Enter:

   ```powershell
   gh auth login
   ```

4. Te va a hacer preguntas. Responde así (usa las flechas y Enter):
   - *What account?* → **GitHub.com**
   - *Preferred protocol?* → **HTTPS**
   - *Authenticate Git with your GitHub credentials?* → **Yes (Y)**
   - *How would you like to authenticate?* → **Login with a web browser**
5. Te muestra un código corto, presiona Enter, se abre el navegador, pega el código y autoriza.

✅ Listo, tu terminal ya está conectada con GitHub.

---

## 🎉 Ya está todo. ¿Y ahora?

A partir de aquí, **tu Claude te ayuda con lo que sea**. Abre Warp, escribe `claude`, y pídele
cosas en español, como si le escribieras a una persona. Por ejemplo:

- "Hazme una lista de pendientes para hoy."
- "Resume estas notas y guárdalas en mi vault."
- "Abre [una página] y dime qué dice."
- "Toma una captura de mi pantalla y dime qué ves." *(primero presiona la tecla `Win + Impr Pant`)*

### Tus comandos especiales
Escribe `/conventions` cuando quieras ver tu menú. Resumen:

| Escribe esto | Qué hace |
|---|---|
| **checkpoint** | Guarda dónde quedaste, en tus notas. |
| **/ss** | Hago "ojos": veo tu última captura de pantalla. (Captura con `Win + Impr Pant`.) |
| **/conventions** | Tu menú de comandos. |
| **/troubleshoot** | Si algo se siente roto, lo reviso y te digo qué pasa. |

---

## 😵 ¿Algo se rompió?

Escribe en Claude:

```
/troubleshoot
```

Yo (tu Claude) reviso todo solito y te digo qué está mal y cómo arreglarlo, en español. Si no se
puede, te ayudo a escribirle un mensajito a Esteban con el problema (sin mostrar tus notas
privadas).

## 🔒 Tu privacidad

Tus notas viven **solo en tu computadora**. Nunca se suben a internet, ni a Esteban, ni a nadie.
Yo solo las leo y escribo localmente para ayudarte.

---

¿Lista? Abre Warp, escribe `claude`, y dime "hola". 💛
