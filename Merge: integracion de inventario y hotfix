from flask import Flask, jsonify, request
import datetime

app = Flask(__name__)

peritajes = [
	{
	   "id":1,
	   "moto":"DAV-510",
	   "Estado":"En Revision"
	}

]

@app.route('/api/registros', methods=['GET'])
def registros():
	return jsonify({
		"inventario":["Yamaha","Pulsar"],
		"servidor":"Anzola",
		"hora":str(datatime.datatime.now()),
		"Peritaje":peritajes
		})




@app.route('/api/peritajes', methods=['GET'])
def obtener_peritajes():
	return jsonify({
		"status":"online",
		"hora_servidor":str(datatime.datatime.now()),
		"peritajes":peritajes})

@app.route('/api/peritajes', methods=['POST'])
def agregar_peritaje():
	nuevo=request.get_json()
	peritajes.append(nuevo)
	return jsonyfy({
		"mensaje":"Peritaje agregado",
		"data":nuevo
	})
if __name__ == '__main__':
	app.run(host='0.0.0.0',port=5000)
