// Start these independently of the airport map. Missing imagery should never hide the village houses or mapped trees.
const json = async (name) => {
	try {
		const r = await fetch('/ground/' + name + '.json')
		if (r.ok) return await r.json()
	} catch {}
}

async function satellite() {
	for (const ext of ['webp', 'png']) {
		const img = new Image()
		img.src = '/ground/sentinel.' + ext
		try {
			await img.decode()
			return img
		} catch {}
	}
}

export async function loadGround() {
	return {}
}
