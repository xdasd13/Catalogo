<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes
 */
$routes->get('/', 'Home::index');

$routes->resource('productos');


//Rutas: LIBROS
$routes->get('/catalogo', 'catalogoController::index');
$routes->get('/catalogo/crear', 'catalogoController::crear'); //Renderiza el FORM
$routes->get('/catalogo/editar/(:num)', 'catalogoController::editar/$1');

$routes->post('/catalogo/guardar', 'catalogoController::guardar'); //<form method="POST">
$routes->get('catalogo/borrar/(:num)', 'catalogoController::borrar/$1');
$routes->post('catalogo/actualizar', 'catalogoController::actualizar');
