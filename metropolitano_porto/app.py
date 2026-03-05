import warnings
warnings.filterwarnings("ignore", category=FutureWarning)
from flask import abort, render_template, Flask
import logging
import db

APP = Flask(__name__)

# Start page
@APP.route('/')
def index():
    stats = {}
    x = db.execute('SELECT COUNT(*) AS viajantes FROM VIAJANTE').fetchone()
    stats.update(x)
    x = db.execute('SELECT COUNT(*) AS zonas FROM ZONA').fetchone()
    stats.update(x)
    x = db.execute('SELECT COUNT(*) AS paragens FROM PARAGEM').fetchone()
    stats.update(x)
    x = db.execute('SELECT COUNT(*) AS linhas FROM LINHA').fetchone()
    stats.update(x)
    x = db.execute('SELECT COUNT(*) AS veiculos FROM VEICULO').fetchone()
    stats.update(x)
    logging.info(stats)
    return render_template('index.html',stats=stats)

@APP.route('/init/')
def init(): 
    return render_template('init.html', init=db.init())


@APP.route('/viajantes/')
def list_viajantes():
    viajantes = db.execute(
      '''
      SELECT ID, Nome, PData_de_Validade, PPreco, PN_de_Passe 
      FROM VIAJANTE
      ORDER BY Nome
      ''').fetchall()
    return render_template('viajante-list.html', viajantes=viajantes)

@APP.route('/viajantes/<string:id>/')
def get_viajante(id):
    viajante = db.execute(
      '''
      SELECT ID, Nome, PData_de_Validade, PPreco, PN_de_Passe  
      FROM VIAJANTE 
      WHERE ID = %s
      ''', id).fetchone()


    if viajante is None:
     abort(404, 'ID {} does not exist.'.format(id))

    zonas = db.execute(
      '''
      SELECT Nome_Z, Area 
      FROM TEM_ACESSO NATURAL JOIN ZONA
      WHERE ID = %s 
      ORDER BY Nome_Z
      ''', id).fetchall();

    return render_template('viajante.html', 
             viajante=viajante, zonas=zonas)

@APP.route('/viajantes/search/<expr>/')
def search_viajantes(expr):
  search = { 'expr': expr }
  expr = '%' + expr + '%'
  viajantes = db.execute(
      ''' 
      SELECT ID, Nome
      FROM VIAJANTE 
      WHERE Nome LIKE %s
      ''', expr).fetchall()
  return render_template('viajante-search.html',
           search=search,viajantes=viajantes)


@APP.route('/zonas/')
def list_zonas():
    zonas = db.execute(
      '''
      SELECT Nome_Z, Area
      FROM ZONA
      ORDER BY Nome_Z
      ''').fetchall()
    return render_template('zona-list.html', zonas=zonas)

@APP.route('/zonas_viajantes/')
def list_zonas_viajantes():
    zonas = db.execute(
      '''
      SELECT Nome_Z, COUNT(*) AS QV
      FROM VIAJANTE NATURAL JOIN TEM_ACESSO NATURAL JOIN ZONA
      GROUP BY Nome_Z
      ''').fetchall()
    return render_template('zona_viajantes-list.html', zonas=zonas)

@APP.route('/zonas/<string:id>/')
def get_zona(id):
    zona = db.execute(
      '''
      SELECT Nome_Z, Area 
      FROM ZONA 
      WHERE Nome_Z = %s
      ''', id).fetchone()


    if zona is None:
     abort(404, 'Nome_Z {} does not exist.'.format(id))

    viajantes = db.execute(
      '''
      SELECT ID, Nome, PData_de_Validade, PPreco, PN_de_Passe 
      FROM TEM_ACESSO NATURAL JOIN VIAJANTE
      WHERE Nome_Z = %s 
      ORDER BY Nome
      ''', id).fetchall()

    paragens = db.execute(
      '''
      SELECT Nome_P, Nome_Z 
      FROM PARAGEM
      WHERE Nome_Z = %s 
      ORDER BY Nome_P
      ''', id).fetchall()

    linhas = db.execute(
      '''
      SELECT N_da_linha, Nome_L, Cor, Horario, Extensao_da_linha,N_de_estacoes
      FROM POSSUI NATURAL JOIN LINHA
      WHERE Nome_Z = %s 
      ORDER BY N_da_linha
      ''', id).fetchall()

    concelhos = db.execute(
      '''
      SELECT Nome_Z, Concelho
      FROM CONCELHO
      WHERE Nome_Z = %s 
      ORDER BY Concelho
      ''', id).fetchall();

    return render_template('zona.html', 
             zona=zona, viajantes=viajantes, paragens=paragens, linhas=linhas, concelhos=concelhos)

#Paragens
@APP.route('/paragens/')
def list_paragens():
    paragens = db.execute(
      '''
      SELECT Nome_P, Nome_Z
      FROM PARAGEM
      ORDER BY Nome_P
      ''').fetchall()
    return render_template('paragem-list.html', paragens=paragens)

@APP.route('/paragens/<string:id>/')
def get_paragem(id):
    paragem = db.execute(
      '''
      SELECT Nome_P, Nome_Z 
      FROM PARAGEM 
      WHERE Nome_P = %s
      ''', id).fetchone()

    if paragem is None:
     abort(404, 'Nome_P {} does not exist.'.format(id))

    linhas = db.execute(
      '''
      SELECT N_da_linha, Nome_L, Cor, Horario, Extensao_da_linha,N_de_estacoes
      FROM INCLUI NATURAL JOIN LINHA
      WHERE Nome_P = %s 
      ORDER BY N_da_linha
      ''', id).fetchall()

    veiculos = db.execute(
      '''
      SELECT ID_V, N_da_linha, N_de_carruagens, capacidade
      FROM PARA NATURAL JOIN VEICULO
      WHERE Nome_P = %s 
      ORDER BY ID_V
      ''', id).fetchall();

    return render_template('paragem.html', 
             paragem=paragem, linhas=linhas, veiculos=veiculos)

#Linhas
@APP.route('/linhas/')
def list_linhas():
    linhas = db.execute(
      '''
      SELECT N_da_linha, Nome_L, Cor, Horario, Extensao_da_linha,N_de_estacoes 
      FROM LINHA
      ORDER BY N_da_linha
      ''').fetchall()
    return render_template('linha-list.html', linhas=linhas)

@APP.route('/linhas/<string:id>/')
def get_linha(id):
    linha = db.execute(
      '''
      SELECT N_da_linha, Nome_L, Cor, Horario, Extensao_da_linha,N_de_estacoes
      FROM INCLUI NATURAL JOIN LINHA
      WHERE N_da_linha = %s 
      ''', id).fetchone()

    if linha is None:
     abort(404, 'Nome_P {} does not exist.'.format(id))

    zonas = db.execute(
      '''
      SELECT Nome_Z, Area
      FROM POSSUI NATURAL JOIN ZONA
      WHERE N_da_linha = %s 
      ORDER BY Nome_Z
      ''', id).fetchall()

    paragens = db.execute(
      '''
      SELECT Nome_P, Nome_Z 
      FROM INCLUI NATURAL JOIN PARAGEM 
      WHERE N_da_linha = %s
      ORDER BY Nome_P
      ''', id).fetchall()
    
    veiculos = db.execute(
    '''
    SELECT ID_V, N_da_linha, N_de_carruagens, capacidade
    FROM LINHA NATURAL JOIN VEICULO
    WHERE N_da_linha = %s
    ORDER BY ID_V
    ''', id).fetchall();

    return render_template('linha.html', 
             linha=linha, zonas=zonas, paragens=paragens, veiculos=veiculos)

@APP.route('/linhas/search/<expr>/')
def search_linhas(expr):
  search = { 'expr': expr }
  linhas = db.execute(
      ''' 
      SELECT N_da_linha, VIAJANTE.Nome 
      FROM LINHA NATURAL JOIN POSSUI NATURAL JOIN ZONA NATURAL JOIN TEM_ACESSO NATURAL JOIN VIAJANTE 
      WHERE N_da_linha = %s;
      ''', expr).fetchall()
  return render_template('linha-search.html',
           search=search,linhas=linhas)

#veiculos
@APP.route('/veiculos/')
def list_veiculos():
    veiculos = db.execute(
      '''
      SELECT ID_V, N_da_linha, N_de_carruagens, capacidade
      FROM VEICULO
      ORDER BY ID_V
      ''').fetchall()
    return render_template('veiculo-list.html', veiculos=veiculos)


@APP.route('/veiculos/<int:id>/')
def view_paragens_by_veiculo(id):
  veiculo = db.execute(
    '''
     SELECT ID_V, N_da_linha, N_de_carruagens, capacidade
     FROM VEICULO
     WHERE ID_V = %s
    ''', id).fetchone()

  if veiculo is None:
     abort(404, 'Veiculo id {} does not exist.'.format(id))

  linhas = db.execute(
    '''
    SELECT N_da_linha, Nome_L, Cor, Horario, Extensao_da_linha,N_de_estacoes 
    FROM VEICULO NATURAL JOIN LINHA
    WHERE ID_V = %s
    ORDER BY N_da_linha
    ''', id).fetchall()

  paragens = db.execute(
    '''
    SELECT Nome_P, Nome_Z
    FROM PARAGEM NATURAL JOIN PARA
    WHERE ID_V = %s
    ORDER BY Nome_P
    ''', id).fetchall()

  para = db.execute(
      '''
      SELECT Nome_P, ID_V, Horario
      FROM PARA
      WHERE ID_V = %s 
      ORDER BY Horario
      ''', id).fetchall();

  return render_template('veiculo.html', 
           veiculo=veiculo, linhas=linhas, paragens=paragens, para=para)