import type { CareDetails, Plant, PlantCategory } from '@/types/database';

export interface ResolvedCareDetails {
  frost_resistance: string;
  foliage_type: string;
  pollinators: string;
  size_5_years: string;
  growth_speed: string;
  flowering: string;
  maintenance: string;
  pruning: string;
  fertilization: string;
  compatibility: string[];
  calendar: {
    spring: string;
    summer: string;
    autumn: string;
    winter: string;
  };
  troubleshooting: {
    yellow_leaves: string;
    watering_check: string;
    no_flowers: string;
    pests: string;
  };
  faqs: {
    can_move: string;
    loses_leaves: string;
    maintenance_note: string;
  };
  interesting_facts: {
    origin_history: string;
    botanical_fact: string;
    curiosities: string;
  };
}

const DEFAULTS_BY_CATEGORY: Record<PlantCategory, ResolvedCareDetails> = {
  Interior: {
    frost_resistance: 'Solo interior (no tolera heladas)',
    foliage_type: 'Perenne todo el año',
    pollinators: 'Follaje ornamental de interior',
    size_5_years: '60 cm a 1,4 m en maceta',
    growth_speed: 'Medio',
    flowering: 'Follaje decorativo (floración rara en interior)',
    maintenance: 'Bajo a moderado',
    pruning: 'Retirar solo hojas amarillas o secas desde la base en cualquier época.',
    fertilization: 'Abono líquido para hojas verdes cada 20 días en primavera y verano.',
    compatibility: ['Potus', 'Sansevieria', 'Zamioculca', 'Singonio'],
    calendar: {
      spring: 'Limpiar hojas del polvo, retomar fertilización y trasplantar si asoman raíces.',
      summer: 'Mantener lejos del aire acondicionado directo y pulverizar en días muy secos.',
      autumn: 'Espaciar el riego progresivamente al bajar las horas de luz.',
      winter: 'Riego mínimo y alejar de estufas o radiadores.',
    },
    troubleshooting: {
      yellow_leaves: 'Casi siempre es exceso de agua o drenaje tapado. Revisá que el plato no acumule agua.',
      watering_check: 'Introducí el dedo 3 cm en la tierra: si sale húmeda, esperá 3 a 4 días más.',
      no_flowers: 'Las plantas de interior priorizan follaje; necesitan buena luz indirecta para vigor.',
      pests: 'Puntos blancos algodonosos suelen ser cochinillas: limpiá con algodón y alcohol diluido o jabón potásico.',
    },
    faqs: {
      can_move: 'Sí, pero evitá cambios bruscos de sombra total a sol directo.',
      loses_leaves: 'No, conserva sus hojas todo el año si no sufre frío intenso.',
      maintenance_note: 'Mantenimiento bajo: limpiar hojas y controlar humedad del sustrato antes de regar.',
    },
    interesting_facts: {
      origin_history: 'La mayoría de las especies de interior provienen de sotobosques tropicales y subtropicales, donde crecen protegidas bajo la copa de árboles altos.',
      botanical_fact: 'Sus hojas anchas y cerosas están adaptadas para captar luz difusa con alta eficiencia y reducir la pérdida de humedad en ambientes cerrados.',
      curiosities: 'Tener follaje vivo en interiores ayuda a mejorar la percepción de bienestar y aporta humedad ambiental mediante transpiración natural.',
    },
  },
  Exterior: {
    frost_resistance: 'Resiste heladas leves de Buenos Aires',
    foliage_type: 'Perenne o semicaduca según invierno',
    pollinators: 'Atrae abejas, mariposas y picaflores',
    size_5_years: '1,2 m a 2,5 m (según maceta o tierra)',
    growth_speed: 'Medio a rápido',
    flowering: 'Primavera y Verano',
    maintenance: 'Bajo a moderado',
    pruning: 'Poda de limpieza a fines de invierno; no cortar más de un tercio de la copa.',
    fertilization: 'Compost o fertilizante granulado equilibrado al inicio de primavera y verano.',
    compatibility: ['Lavanda', 'Salvia Azul', 'Abelia', 'Dietes'],
    calendar: {
      spring: 'Abonar, controlar pulgones en brotes tiernos y aumentar el riego gradualmente.',
      summer: 'Regar temprano a la mañana o al atardecer; proteger raíces con mantillo.',
      autumn: 'Reducir fertilización y preparar estructura con poda suave tras la floración.',
      winter: 'Riego muy espaciado (solo si no llueve) y proteger ejemplares jóvenes de heladas fuertes.',
    },
    troubleshooting: {
      yellow_leaves: 'Puede ser falta de nutrientes (clorosis), exceso de lluvia o suelo muy compacto.',
      watering_check: 'En tierra firme regar profundo 2 veces/sem en verano; en maceta cuando seque la superficie.',
      no_flowers: 'Suele deberse a falta de horas de sol directo o a una poda realizada tarde en primavera.',
      pests: 'Hormigas y pulgones aparecen en brotes nuevos: aplicá jabón potásico o tierra de diatomeas.',
    },
    faqs: {
      can_move: 'En maceta sí; en tierra firme conviene elegir su lugar definitivo antes de plantar.',
      loses_leaves: 'Algunas especies pierden hojas en julio-agosto y rebrotan con fuerza en septiembre.',
      maintenance_note: 'Rústica una vez arraigada; el mayor cuidado es el primer verano.',
    },
    interesting_facts: {
      origin_history: 'Muchas ornamentales de exterior fueron seleccionadas históricamente para parques y jardines por su resistencia a vientos, lluvias y cambios estacionales.',
      botanical_fact: 'Al desarrollar raíces profundas en tierra firme, logran regular mejor su temperatura y tolerar períodos cortos de sequía.',
      curiosities: 'Sus ciclos de brotación y floración acompañan el fotoperíodo local, convirtiéndolas en refugio y alimento clave para fauna benéfica del jardín.',
    },
  },
  'Árboles y Arbustos': {
    frost_resistance: 'Resiste heladas moderadas una vez establecido',
    foliage_type: 'Perenne o caduco según especie',
    pollinators: 'Atrae aves, abejas y mariposas',
    size_5_years: '1,5 m a 4 m (según porte y poda)',
    growth_speed: 'Medio',
    flowering: 'Primavera y Verano',
    maintenance: 'Bajo a moderado',
    pruning: 'Poda de formación o limpieza a fines de invierno antes de la brotación.',
    fertilization: 'Compost maduro o fertilizante orgánico al pie en primavera.',
    compatibility: ['Abelia', 'Lavanda', 'Buxus', 'Gramíneas'],
    calendar: {
      spring: 'Aportar compost, revisar brotes nuevos y reforzar riegos en ejemplares jóvenes.',
      summer: 'Riego profundo espaciado y mantillo en la base para conservar humedad.',
      autumn: 'Disminuir fertilización y aprovechar para trasplantes a raíz desnuda.',
      winter: 'Realizar podas estructurales y proteger troncos jóvenes de heladas intensas.',
    },
    troubleshooting: {
      yellow_leaves: 'Posible clorosis férrica o drenaje deficiente en suelos muy arcillosos.',
      watering_check: 'Riegos profundos y espaciados estimulan raíces fuertes y profundas.',
      no_flowers: 'Evaluar horas de sol directo o exceso de nitrógeno en el abono.',
      pests: 'Controlar cochinillas y pulgones en brotes tiernos con aceite de neem o jabón potásico.',
    },
    faqs: {
      can_move: 'Solo ejemplares jóvenes en otoño-invierno; adultos requieren ubicación definitiva.',
      loses_leaves: 'Las especies caducas pierden hojas en otoño-invierno y rebrotan en primavera.',
      maintenance_note: 'El primer año tras la plantación es clave para asegurar el arraigo.',
    },
    interesting_facts: {
      origin_history: 'Árboles y arbustos forman la estructura permanente de parques, veredas y jardines aportando sombra, reparo y biodiversidad.',
      botanical_fact: 'Sus copas moderan el microclima del jardín reduciendo varios grados la temperatura del suelo en verano.',
      curiosities: 'Una buena combinación de especies perennes y caducas ofrece sombra en verano y sol en invierno.',
    },
  },
  Frutales: {
    frost_resistance: 'Muchas especies agradecen horas de frío invernal',
    foliage_type: 'Caduco o perenne (cítricos)',
    pollinators: 'Muy atractivo para abejas polinizadoras',
    size_5_years: '1,8 m a 3,5 m (según pie e injerto)',
    growth_speed: 'Medio a rápido',
    flowering: 'Fines de invierno y Primavera',
    maintenance: 'Moderado (poda y abonado estacional)',
    pruning: 'Poda de fructificación en invierno para airear la copa y estimular yemas florales.',
    fertilization: 'Abono rico en potasio y fósforo en primavera y cuaje de frutos.',
    compatibility: ['Aromáticas', 'Caléndula', 'Capuchina', 'Lavanda'],
    calendar: {
      spring: 'Proteger flores de heladas tardías, abonar y vigilar pulgones en brotes.',
      summer: 'Riego regular durante el engorde del fruto para evitar caídas prematuras.',
      autumn: 'Cosecha de variedades tardías y aporte de compost alrededor del plato.',
      winter: 'Poda sanitaria y tratamientos preventivos de invierno en caducifolios.',
    },
    troubleshooting: {
      yellow_leaves: 'Común en cítricos por falta de hierro o magnesio; aplicar quelatos o humus.',
      watering_check: 'Evitar estrés hídrico durante floración y cuaje para mejorar la cosecha.',
      no_flowers: 'Falta de sol pleno, poda excesiva o vecería natural del árbol.',
      pests: 'Mosca de la fruta, pulgones y cochinillas; usar trampas cromáticas y jabón potásico.',
    },
    faqs: {
      can_move: 'En maceta grande (40-60 L) funcionan muy bien variedades enanas o cítricos.',
      loses_leaves: 'Los frutales de carozo y pepita pierden las hojas en invierno; cítricos y palto son perennes.',
      maintenance_note: 'Requiere al menos 6 horas de sol directo para buena producción.',
    },
    interesting_facts: {
      origin_history: 'Cultivados desde milenios en huertas familiares, permiten cosechar fruta fresca libre de químicos en casa.',
      botanical_fact: 'La mayoría de los frutales comerciales están injertados para dar fruta antes y mantener un tamaño manejable.',
      curiosities: 'Acompañarlos con aromáticas y flores atrae polinizadores que aumentan notablemente el cuaje.',
    },
  },
  'Nativas Argentinas': {
    frost_resistance: 'Adaptadas al clima regional argentino',
    foliage_type: 'Perenne, semicaduca o caduca según ecorregión',
    pollinators: 'Imán para mariposas, picaflores y abejas nativas',
    size_5_years: 'Variable según especie (1 m a 5 m)',
    growth_speed: 'Medio a rápido',
    flowering: 'Primavera a Otoño',
    maintenance: 'Muy bajo una vez arraigadas',
    pruning: 'Poda mínima, solo limpieza de ramas secas o despeje de paso.',
    fertilization: 'Generalmente no requiere fertilizantes químicos; basta compost suave.',
    compatibility: ['Gramíneas nativas', 'Salvias', 'Verbenas', 'Lantanas'],
    calendar: {
      spring: 'Brotación vigorosa y pico de atracción de polinizadores locales.',
      summer: 'Excelente tolerancia al calor y lluvias estivales; bajo requerimiento hídrico.',
      autumn: 'Muchas especies ofrecen floraciones tardías o frutos para aves.',
      winter: 'Reposo invernal natural; evitar riegos innecesarios.',
    },
    troubleshooting: {
      yellow_leaves: 'Suele ocurrir por exceso de riego o suelos demasiado enmendados.',
      watering_check: 'Regar el primer año; luego toleran lluvias naturales con riegos de apoyo en sequías.',
      no_flowers: 'Necesitan buena exposición solar y poco nitrógeno.',
      pests: 'Suelen tener alta sanidad natural; insectos locales forman parte del ecosistema.',
    },
    faqs: {
      can_move: 'Muchas especies de raíz pivotante prefieren ubicación definitiva desde jóvenes.',
      loses_leaves: 'Algunas nativas del norte y centro pierden parte del follaje en invierno.',
      maintenance_note: 'Consumen mucha menos agua y atraen fauna benéfica autóctona.',
    },
    interesting_facts: {
      origin_history: 'Pertenecen a la flora autóctona de Argentina, desde la selva misionera y el espinal hasta la estepa y el bosque andino-patagónico.',
      botanical_fact: 'Coevolucionaron durante miles de años con mariposas y aves locales como hospederas y fuente de néctar.',
      curiosities: 'Incorporar nativas en balcones y jardines crea corredores biológicos urbanos.',
    },
  },
  'Trepadoras y Cubresuelos': {
    frost_resistance: 'Resiste heladas leves a moderadas según especie',
    foliage_type: 'Perenne o semicaduca de rápida cobertura',
    pollinators: 'Atrae mariposas y picaflores en variedades floríferas',
    size_5_years: 'Cobertura de 2 m a 6 m en pérgolas o canteros',
    growth_speed: 'Rápido',
    flowering: 'Primavera y Verano',
    maintenance: 'Bajo a moderado (guiado y poda de control)',
    pruning: 'Despuntar guías tras la floración para densificar y mantener límites.',
    fertilization: 'Compost o fertilizante equilibrado en primavera para sostener el crecimiento.',
    compatibility: ['Pérgolas', 'Rejas', 'Muros', 'Bajo árboles'],
    calendar: {
      spring: 'Guiar brotes nuevos sobre tutores o alambres y abonar suavemente.',
      summer: 'Riego regular en macetas o bordes soleados para sostener la floración.',
      autumn: 'Recortar guías desordenadas y limpiar hojas secas.',
      winter: 'Proteger la base en zonas frías con mantillo si la especie es subtropical.',
    },
    troubleshooting: {
      yellow_leaves: 'Revisar drenaje en macetas o falta de nutrientes por crecimiento rápido.',
      watering_check: 'Los cubresuelos de sombra requieren humedad pareja sin encharcar.',
      no_flowers: 'Falta de sol directo o exceso de poda en ramas floríferas.',
      pests: 'Pulgones en puntas tiernas; controlar temprano con jabón potásico.',
    },
    faqs: {
      can_move: 'En maceta con tutor sí; en tierra firme conviene definir bien el soporte.',
      loses_leaves: 'Muchas trepadoras mantienen follaje todo el año en climas templados.',
      maintenance_note: 'Ideales para ganar verde vertical sin ocupar superficie de suelo.',
    },
    interesting_facts: {
      origin_history: 'Utilizadas históricamente para vestir pérgolas, muros y taludes, combinan estética con control térmico.',
      botanical_fact: 'Las plantas tapizantes reducen la evaporación del suelo y frenan el crecimiento de malezas.',
      curiosities: 'Una pérgola cubierta con trepadoras puede bajar varios grados la temperatura de una galería en verano.',
    },
  },
  Acuáticas: {
    frost_resistance: 'Rizomas resistentes bajo el agua si no se congela el fondo',
    foliage_type: 'Emergente, flotante o palustre',
    pollinators: 'Atrae libélulas, abejas y ranitas benéficas',
    size_5_years: '30 cm a 1,8 m según profundidad y especie',
    growth_speed: 'Rápido en temporada cálida',
    flowering: 'Primavera y Verano',
    maintenance: 'Bajo (limpieza de hojas viejas)',
    pruning: 'Retirar hojas amarillas o flores marchitas antes de que se descompongan en el agua.',
    fertilization: 'Pastillas de abono lento para acuáticas enterradas en la maceta sumergida.',
    compatibility: ['Estanques', 'Fuentes', 'Bañados', 'Peces ornamentales'],
    calendar: {
      spring: 'Dividir rizomas apretados y aplicar abono en pastillas en las canastas.',
      summer: 'Reponer agua evaporada y disfrutar la máxima floración.',
      autumn: 'Retirar follaje seco para mantener el agua limpia y oxigenada.',
      winter: 'Reposo natural bajo el agua; evitar fertilizar.',
    },
    troubleshooting: {
      yellow_leaves: 'Falta de sol directo o maceta con sustrato agotado.',
      watering_check: 'Mantener el nivel de agua estable según la profundidad recomendada de la especie.',
      no_flowers: 'Nenúfares y lotos necesitan al menos 5-6 horas de sol directo para florecer.',
      pests: 'Pulgones acuáticos en hojas emergentes: lavar con agua o retirar manualmente.',
    },
    faqs: {
      can_move: 'Sí, cultivadas en canastas o macetas cerradas dentro del estanque o fuente.',
      loses_leaves: 'En invierno muchas acuáticas entran en reposo y rebrotan desde el rizoma en primavera.',
      maintenance_note: 'Ayudan a oxigenar el agua y competir contra algas filamentosas.',
    },
    interesting_facts: {
      origin_history: 'Desde los jardines acuáticos orientales hasta los humedales del Litoral y Delta argentino, aportan vida y frescura.',
      botanical_fact: 'Sus raíces y microorganismos asociados filtran nutrientes en exceso del agua.',
      curiosities: 'Incluso en un balcón pueden cultivarse en tinas o macetones impermeabilizados sin desagüe.',
    },
  },
  Aromáticas: {
    frost_resistance: 'Resiste heladas moderadas',
    foliage_type: 'Perenne aromática',
    pollinators: 'Muy atractiva para abejas y mariposas',
    size_5_years: '40 cm a 90 cm (arbusto compacto)',
    growth_speed: 'Rápido',
    flowering: 'Primavera y Verano',
    maintenance: 'Bajo (agradece cosecha frecuente)',
    pruning: 'Cortar puntas con frecuencia para que ramifique; evitar cortar madera vieja leñosa.',
    fertilization: 'Humus de lombriz o compost liviano en primavera; evitar excesos para no perder aroma.',
    compatibility: ['Romero', 'Lavanda', 'Tomillo', 'Orégano'],
    calendar: {
      spring: 'Poda de rejuvenecimiento y aporte liviano de humus.',
      summer: 'Cosechar temprano a la mañana cuando concentra más aceites esenciales.',
      autumn: 'Recortar flores secas y espaciar el riego.',
      winter: 'Evitar encharcamientos con lluvias frías; mantener en lugar soleado.',
    },
    troubleshooting: {
      yellow_leaves: 'Exceso de agua o maceta sin buen drenaje (especialmente en lavandas y romeros).',
      watering_check: 'Mejor quedarse corto que pasarse: dejá secar la capa superior entre riegos.',
      no_flowers: 'Necesita al menos 5-6 horas de sol directo diario para florecer abundante.',
      pests: 'Mosca blanca o pulgones en brotes tiernos: rociar con infusión de ajo o jabón potásico.',
    },
    faqs: {
      can_move: 'Sí, siempre buscando el rincón más soleado y ventilado.',
      loses_leaves: 'Conserva follaje todo el año (salvo albahaca que es anual de verano).',
      maintenance_note: 'Cuanto más la usás en cocina o mate con cortes limpios, más linda crece.',
    },
    interesting_facts: {
      origin_history: 'Desde la Antigüedad mediterránea y americana, las aromáticas se cultivaron en huertas medicinales y monasterios tanto por su aroma como por sus usos culinarios.',
      botanical_fact: 'El perfume característico proviene de aceites esenciales almacenados en tricomas glandulares que la planta produce como defensa natural.',
      curiosities: 'Un ligero estrés hídrico y muchas horas de sol suelen concentrar todavía más sus aceites aromáticos antes de la cosecha.',
    },
  },
  Suculentas: {
    frost_resistance: 'Proteger bajo techo si hay heladas (< 3 °C)',
    foliage_type: 'Perenne suculenta',
    pollinators: 'Varas florales atractivas para insectos',
    size_5_years: '15 cm a 45 cm (forma colonias)',
    growth_speed: 'Lento a medio',
    flowering: 'Fines de invierno o Primavera',
    maintenance: 'Muy bajo',
    pruning: 'Quitar hojas basales secas y cortar varas florales cuando se marchiten.',
    fertilization: 'Fertilizante bajo en nitrógeno para suculentas 1 vez al mes en primavera-verano.',
    compatibility: ['Echeveria', 'Crassula', 'Sedum', 'Aloe Vera'],
    calendar: {
      spring: 'Época ideal para reproducir por hoja o esqueje y renovar sustrato.',
      summer: 'Regar cada 7-10 días sin mojar el centro de la roseta al sol fuerte.',
      autumn: 'Disfrutar los tonos rojizos por el contraste térmico; espaciar riego.',
      winter: 'Riego casi nulo (1 vez al mes) y resguardo de lluvias heladas.',
    },
    troubleshooting: {
      yellow_leaves: 'Hojas inferiores blandas y translúcidas indican exceso de agua urgente.',
      watering_check: 'Sus hojas arrugadas piden agua; si están firmes y gorditas, todavía no regar.',
      no_flowers: 'Necesita buena amplitud térmica y sol directo suave para inducir floración.',
      pests: 'Cochinilla algodonosa en axilas o raíces: limpiar con alcohol 70% y cambiar sustrato si persiste.',
    },
    faqs: {
      can_move: 'Sí, pero acostumbrala al sol pleno de forma gradual para no quemar sus hojas.',
      loses_leaves: 'No; solo seca las hojas más viejas de la base de forma natural.',
      maintenance_note: 'Ideal para principiantes: el secreto es maceta con agujero y sustrato mineral.',
    },
    interesting_facts: {
      origin_history: 'Originarias de zonas áridas y rocosas de África y América, evolucionaron para sobrevivir largos períodos sin lluvia.',
      botanical_fact: 'Almacenan agua en tejidos especializados (parénquima acuífero) de hojas o tallos, y muchas realizan fotosíntesis CAM abriendo estomas de noche.',
      curiosities: 'Con frío moderado y buena luz, varias especies activan pigmentos protectores (antocianinas) que tiñen sus bordes de rojo o violeta.',
    },
  },
  Cactus: {
    frost_resistance: 'Tolera frío seco; proteger de heladas húmedas',
    foliage_type: 'Perenne xerófita',
    pollinators: 'Flores vistosas atractivas para abejas',
    size_5_years: '20 cm a 1,2 m según especie',
    growth_speed: 'Lento',
    flowering: 'Primavera y Verano',
    maintenance: 'Mínimo',
    pruning: 'No requiere poda; retirar frutos o flores secas.',
    fertilization: 'Abono específico para cactus diluido a mitad de dosis en primavera y verano.',
    compatibility: ['Echinopsis', 'Mammillaria', 'Opuntia', 'Agave'],
    calendar: {
      spring: 'Reactivar riego suavemente tras el reposo invernal.',
      summer: 'Riego cada 15 días en maceta solo cuando el sustrato esté seco por completo.',
      autumn: 'Ir suspendiendo el riego a partir de abril-mayo.',
      winter: 'Reposo invernal casi seco para estimular la floración de primavera.',
    },
    troubleshooting: {
      yellow_leaves: 'Base blanda o amarillenta en el tallo señala pudrición por humedad retenida.',
      watering_check: 'Ante la duda, no regar: un cactus soporta semanas seco pero no días encharcado.',
      no_flowers: 'Necesita reposo invernal fresco y seco + mucho sol directo en primavera.',
      pests: 'Cochinilla en grietas o base: cepillar suavemente con alcohol diluido.',
    },
    faqs: {
      can_move: 'Sí, buscando siempre la ubicación con mayor cantidad de horas de sol.',
      loses_leaves: 'No tiene hojas caducas; mantiene su estructura todo el año.',
      maintenance_note: 'Mantenimiento mínimo: sustrato muy arenoso/mineral y drenaje perfecto.',
    },
    interesting_facts: {
      origin_history: 'Familia botánica nativa casi por completo del continente americano, adaptada desde desiertos cálidos hasta alturas andinas.',
      botanical_fact: 'Sus espinas son hojas modificadas que nacen de estructuras exclusivas llamadas areolas, ayudando a dar sombra al tallo y condensar rocío.',
      curiosities: 'A pesar de su aspecto rústico, producen algunas de las flores más vistosas del reino vegetal cuando reciben reposo invernal seco.',
    },
  },
};

export function getEffectiveCareDetails(plant: Plant): ResolvedCareDetails {
  const base = DEFAULTS_BY_CATEGORY[plant.category] || DEFAULTS_BY_CATEGORY.Exterior;
  const custom: CareDetails = plant.care_details || {};

  return {
    frost_resistance: custom.frost_resistance || base.frost_resistance,
    foliage_type: custom.foliage_type || base.foliage_type,
    pollinators: custom.pollinators || base.pollinators,
    size_5_years: custom.size_5_years || base.size_5_years,
    growth_speed: custom.growth_speed || base.growth_speed,
    flowering: custom.flowering || base.flowering,
    maintenance: custom.maintenance || base.maintenance,
    pruning: custom.pruning || base.pruning,
    fertilization: custom.fertilization || base.fertilization,
    compatibility:
      custom.compatibility && custom.compatibility.length > 0
        ? custom.compatibility
        : base.compatibility,
    calendar: {
      spring: custom.calendar?.spring || base.calendar.spring,
      summer: custom.calendar?.summer || base.calendar.summer,
      autumn: custom.calendar?.autumn || base.calendar.autumn,
      winter: custom.calendar?.winter || base.calendar.winter,
    },
    troubleshooting: {
      yellow_leaves: custom.troubleshooting?.yellow_leaves || base.troubleshooting.yellow_leaves,
      watering_check: custom.troubleshooting?.watering_check || base.troubleshooting.watering_check,
      no_flowers: custom.troubleshooting?.no_flowers || base.troubleshooting.no_flowers,
      pests: custom.troubleshooting?.pests || base.troubleshooting.pests,
    },
    faqs: {
      can_move: custom.faqs?.can_move || base.faqs.can_move,
      loses_leaves: custom.faqs?.loses_leaves || base.faqs.loses_leaves,
      maintenance_note: custom.faqs?.maintenance_note || base.faqs.maintenance_note,
    },
    interesting_facts: {
      origin_history:
        custom.interesting_facts?.origin_history ||
        `${plant.name} (${plant.scientific_name}) forma parte de las especies seleccionadas en vivero dentro de la categoría ${plant.category}. ${base.interesting_facts.origin_history}`,
      botanical_fact:
        custom.interesting_facts?.botanical_fact ||
        `En cultivo, ${plant.name} se identifica por su porte de ${base.foliage_type.toLowerCase()} y requiere ${plant.light.toLowerCase()}. ${base.interesting_facts.botanical_fact}`,
      curiosities:
        custom.interesting_facts?.curiosities ||
        `${base.interesting_facts.curiosities} En jardines y macetas suele combinarse muy bien junto a ${base.compatibility.slice(0, 3).join(', ')}.`,
    },
  };
}
