import {cpSync,rmSync} from 'fs';
rmSync('dist',{recursive:true,force:true});cpSync('public','dist',{recursive:true});
for(const f of ['sql-wasm.js','sql-wasm.wasm'])cpSync('node_modules/sql.js/dist/'+f,'dist/'+f);
