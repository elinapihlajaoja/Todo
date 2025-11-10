import jwt from 'jsonwebtoken'

const {verify} = jwt

const auth = (req,res,next) => {
    const token = req.headers['authorization']
    // console.log("Full headers:", req.headers)
    console.log("Auth middleware - received token1:", token)

    // const token2 = req.headers.authorization;

    // console.log("Auth middleware - received token2:", token2);

    if (!token) {
        return res.status(405).json({message: 'ZZ No token provided'})
    }
    verify(token, process.env.JWT_SECRET_KEY, (err, decoded) => {
        if (err) {
            return res.status(403).json({message: 'ZZ Failed to authenticate token'})
        }
        next()
    })
}

export {auth}