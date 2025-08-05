
-- Base de datos para la app "Chamba"

CREATE TABLE Usuarios (
    id_usuario UUID PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    dni VARCHAR(8),
    telefono VARCHAR(15) NOT NULL,
    correo VARCHAR(100),
    contraseña VARCHAR(255) NOT NULL,
    ubicacion_distrito VARCHAR(100),
    latitud FLOAT,
    longitud FLOAT,
    tipo_usuario VARCHAR(10) CHECK (tipo_usuario IN ('trabajador', 'empresa')),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado_cuenta BOOLEAN DEFAULT TRUE
);

CREATE TABLE Perfiles_Trabajadores (
    id_trabajador UUID PRIMARY KEY REFERENCES Usuarios(id_usuario),
    foto_perfil TEXT,
    edad INT,
    genero VARCHAR(10),
    ocupaciones TEXT[],
    experiencia_texto TEXT,
    video_presentacion TEXT,
    disponibilidad BOOLEAN DEFAULT TRUE,
    calificacion FLOAT DEFAULT 0
);

CREATE TABLE Perfiles_Empresas (
    id_empresa UUID PRIMARY KEY REFERENCES Usuarios(id_usuario),
    nombre_empresa VARCHAR(100),
    rubro VARCHAR(100),
    ruc VARCHAR(11),
    direccion VARCHAR(150),
    descripcion TEXT,
    calificacion FLOAT DEFAULT 0
);

CREATE TABLE Ofertas_Trabajo (
    id_oferta UUID PRIMARY KEY,
    id_empresa UUID REFERENCES Perfiles_Empresas(id_empresa),
    titulo VARCHAR(100),
    descripcion TEXT,
    categoria VARCHAR(50),
    pago_estimado NUMERIC,
    fecha_publicacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_inicio DATE,
    ubicacion_trabajo VARCHAR(100),
    latitud FLOAT,
    longitud FLOAT,
    estado VARCHAR(20) CHECK (estado IN ('activa', 'finalizada', 'oculta'))
);

CREATE TABLE Postulaciones (
    id_postulacion UUID PRIMARY KEY,
    id_oferta UUID REFERENCES Ofertas_Trabajo(id_oferta),
    id_trabajador UUID REFERENCES Perfiles_Trabajadores(id_trabajador),
    fecha_postulacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(20) CHECK (estado IN ('pendiente', 'aceptado', 'rechazado'))
);

CREATE TABLE Mensajes (
    id_chat UUID PRIMARY KEY,
    id_emisor UUID REFERENCES Usuarios(id_usuario),
    id_receptor UUID REFERENCES Usuarios(id_usuario),
    mensaje TEXT NOT NULL,
    fecha_envio TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    leido BOOLEAN DEFAULT FALSE
);

CREATE TABLE Reseñas (
    id_resena UUID PRIMARY KEY,
    tipo_resena VARCHAR(20) CHECK (tipo_resena IN ('empresa', 'trabajador')),
    id_autor UUID REFERENCES Usuarios(id_usuario),
    id_destino UUID REFERENCES Usuarios(id_usuario),
    calificacion INT CHECK (calificacion BETWEEN 1 AND 5),
    comentario TEXT,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
