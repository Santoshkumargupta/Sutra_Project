
// Same cash receipt double issue 
 
delete
from revCollectionMaster
where rcid in (
               35396633919150850,
               44315892167914088,
               44968149818856300,
               67453777360931450
    );



delete
from revCollectionDetail
where collectionid in (
               35396633919150850,
               44315892167914088,
               44968149818856300,
               67453777360931450
    );