function fn() {
  var env = karate.env;
  karate.log('karate.env system property was:', env);

  if (!env) {
    env = 'dev';
  }

  var config = {
    env: env,
    myVarName: 'someValue'
  }

  // 1. CONFIGURACIONES (Siempre antes del return)
  karate.configure('ssl', true);

  if (env == 'dev') {
    // config.foo = 'bar';
  } else if (env == 'e2e') {
    // customize
  }

  // 2. RETORNO (Siempre al final)
  return config;
}