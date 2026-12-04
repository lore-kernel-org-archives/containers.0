Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374448;
	b=n+ceE6lRuA9PhmhT/hSJ1WEOluQUCTRtIxNHoZdzz2qq1xSYWLvgy3fwiuzAEmRFz3D1
	 apu6pK28aUjAnCQeBWKC/0aGC9Xpd4U1M8IgmOkQvwRCRLRYib7n85W2ulOSZnnZwrSDv
	 MCCah7aYbuVuJhs6af4xZI9lPnz5DsMGjiWa7b20SrqEzJyDdYpKzrFCqkKKcWEa/cfka
	 uVq/HBJYvFaKU7481a3GFeEmvWG3kfCkyUnrv1MrWnxSHcFrdREOPZ24sSBLKjfPG2+NX
	 2I2aozLV0OnyEk2Xy/xZMWNvjy79d5n+AAUTGt0QOMz/DmJuuwDIb00Dwd0ct/Qjggw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=F+s7YcuCjBQu8VCRpsXsfyJnTp5uI6M5jkNBOniq7Q8=;
	b=rKAFH3C1FToSkoZgGXfRsAh7sw+klDcJm2apH8PonaB7SqdCtuXLDmrrh7EGaA+qt0Bo
	 GRZbzYTxUHtgM/i+4eCEYQ+usVwruxJsM4gGqscdAFoHXQYzcpEUzaETG1LfdvM915QQl
	 kckz6xPcpAKtF+wrdlzwIjl0f+SWhPe+Sny1B/0nuoTBf9MoBVzM+L3a1hFOZt3dudC4Q
	 a4OdWHpJmmOaQd4xvvxgOUVlTHW8XB39mrVjjnkYeOher+evriOxB+zT4rJj0yFVEzPvh
	 O8aRMlIs+vyGmUV3OY8wzBjdgzshVNt1vXWMpQA6kJ7f6EXaaE0IG7prjmI8XEmEimw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pkP4dA9H;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336D6606A32C
	for <containers@lists.linux.dev>; Fri,  4 Dec 2026 08:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336D6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pkP4dA9H
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so6040775e9.3
        for <containers@lists.linux.dev>; Fri, 04 Dec 2026 00:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796374446; x=1796979246; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=F+s7YcuCjBQu8VCRpsXsfyJnTp5uI6M5jkNBOniq7Q8=;
        b=pkP4dA9HCjbILbiJbkKVM3xLaBzAgSbYaOlL8taP9DD3eb9Dil1eD4aoZ3lggdc873
         vrE7I6cRQAwmW7dvkqSuEBjFg2Ol7lcwlL057pHvmnUsc5teYL1NA+8TVKeT7tgpp8DK
         YvXRCarhIAyC+pBzh31H64DR4a5kPWIy1GNph/Vw8+pe6GNlmsNqa9ncXTVtT40Wg0Tw
         X4MaOBGrgdAn5dyIcwgSaA46kTtMjt7ZHSy01PxUKPzHx6FFd4ibqcDr+Ldec3VwOOtJ
         eZLUuZ4N61ngDS6txwCLhWoUYgC38OFy+Qihz9a1utrT3pfzQt1UkQ2uotZed0z9Xadf
         TedQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374446; x=1796979246;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+s7YcuCjBQu8VCRpsXsfyJnTp5uI6M5jkNBOniq7Q8=;
        b=h/AFsdA4aRJCKv3w/JUcbl5azikLkf9jPsSa+4Hj50cEXDDZDDsmyatofwT/EEhsJI
         rrl5z+lDBaS8LOV/XsM3RrrRqsRDO5TXdW1lIVl1HOoGzXtOxTtN3rvTIHo5ZuTadxBo
         ChNhcrbus1HQ9FptvZLQl/4wCHjx6DqByThVy0Y3/1IMIBio8LOxelGVekudrUBXuQ9g
         L31JcDFT0wh3BBSE8i8ohQ+hVYMnxxgGQZpRNJOjNhYaVkCTBgtrEBlz1T+ahLpjH0Tw
         BEIgIDI0u7B8bs5wQR5DsBkSTJ/DWzm82SfOpGAO3DW0kdOBKI46cItQqg9Qa+yFTgwS
         w6rA==
X-Forwarded-Encrypted: i=1; AL+hErGi+sJr7v9QLe6Ft6h22mKUfs6UQEmoqcXIOYmw7tdooj+JMGJnLF2bEm5epJQqp5dRrRmO/tJyNOaS@lists.linux.dev
X-Gm-Message-State: APuU4Z8U58NZRRvuRVFcGCejmDgtZNgXXattFQJ8JLEv/av0OeuIHdJJ
	IPspF4enLRSyerm7J4rgUmG6mnU61h/p0GjGyn4TbhAyPUI850o5hhJ6Y2GJGH75FeyY
X-Gm-Gg: AZFdTZfJ0ZkjNRDsUj/Sluz9z1atzBdvGIpXuFK/HmLIR2FPoooQnKy6duw1VS+WYZ8
	0oPK8zWA/+1mxM5GJnRLTF52webzUKn9oVK7dO9AiZtub1mcBa96uWJI2K0VFHFajusVsVrPQRc
	31i5pJO6qmlwllzqNzXefdCpr2MrEXpt5+VBIjg2TMopqXg93ZPDaldJJu2k/1BCLJzbiU7g70N
	/zPkX2NG/geBwAmlDUV6S8sp9y9J7AX2TJDVLRatF5FqnbJcV8VuDPIjyUtmMcgeREBBjhYAXKn
	EgdULLyy1Na0sIHsU0rVaSVh52MRPe8MQCEEIupr4lMhWaINHIXRs94Y/MByd8sj3uldBoYJHPU
	OLPjhvTNoQrqxWxzD7auinV60Es4NCgDJwLLeflMy/s698ENEmPhPeo9jksWCQu/bs8fjU7iFXg
	TvxElZiPguCR8vYclyuqbJKPBhblNEuK4D7VU/QSlwXi6vWrscFmuMhZg2/JIestzSjpIr9+OLT
	rKI79LCeyKyTQN/7Bg+645nzGg8vYHjo9g4jdVBCwM1Ci56UwNv+LCAPBg4aDWX3Z3zLOqVxJVl
	WK6/+T6d1F/TGYiSotJZe5/t4c5m62WGsAgCq4BUUE3yPby+XpFG6ZIgaW2/XxAYdO7s7EIbvgY
	2n8q5QPw+nl0=
X-Received: by 2002:a05:600c:a49:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bbeb8bf498mr21654775e9.11.1796374445711;
        Fri, 04 Dec 2026 00:54:05 -0800 (PST)
Received: from [10.0.0.233] (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm4345639f8f.57.2026.12.04.00.54.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:54:05 -0800 (PST)
Message-ID: <197b33ecbf0b1fb9fb941f38dfb26a068cbc4d82.camel@amutable.com>
Subject: Re: [PATCH] userns: skip id map lookup for init_user_ns
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Li Qiang <liqiang01@kylinos.cn>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>, Alexander
 Viro	 <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, 
	containers@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 09:54:03 +0100
In-Reply-To: <20261204064759.49001-1-liqiang01@kylinos.cn>
References: <20261204064759.49001-1-liqiang01@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 14:47 +0800, Li Qiang wrote:
> init_user_ns has an immutable [0, (u32)-2] identity map, so every u32
> id
> (including (u32)-1) maps to itself.=C2=A0 Return id directly when
> ns =3D=3D &init_user_ns, matching initial_idmapping(), to avoid smp_rmb()
> and the map_id_down()/map_id_up() call.
>=20
> Results on 256-CPU Hygon C86-4G (CONFIG_USER_NS=3Dy,
> CONFIG_MITIGATION_RETHUNK=3Dy):
>=20
> =C2=A0 getuid()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 141.8 -> 128.5 ns=C2=A0=C2=A0=C2=A0 (-9.4=
%)
> =C2=A0 getresuid()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 366.1 -> 326.6 ns=C2=A0=C2=A0 (-10.8%)
> =C2=A0 setfsuid(-1)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 167.1 -> 141.6 ns=C2=A0=C2=A0 (-15.2%)
> =C2=A0 fstat() (tmpfs)=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 43=
7.4 -> 413.0 ns=C2=A0=C2=A0=C2=A0 (-5.6%)
> =C2=A0 fstat() (256 threads)=C2=A0=C2=A0 447.3 -> 485.3 Mop/s (+8.5%)
> =C2=A0 fstat() (CLONE_NEWUSER) 437.6 -> 437.6 ns=C2=A0=C2=A0=C2=A0 (-0.0%=
)
>=20
> Signed-off-by: Li Qiang <liqiang01@kylinos.cn>
> ---

Hi Li,

> =C2=A0kernel/user_namespace.c | 38 ++++++++++++++++++++++++++++++++------
> =C2=A01 file changed, 32 insertions(+), 6 deletions(-)
>=20
> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> index cd748e1..dbdf827 100644
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c
> @@ -407,6 +407,31 @@ u32 map_id_up(const struct uid_gid_map *map, u32
> id)
> =C2=A0	return map_id_range_up(map, id, 1);
> =C2=A0}
> =C2=A0
> +/*
> + * The uid, gid and projid maps of init_user_ns are statically
> initialized
> + * to a single identity extent covering [0, (u32)-2] and can never
> be
> + * written (proc_*_map_write() rejects namespaces without a
> parent).=C2=A0 A
> + * lookup in them therefore returns its input unchanged: every valid
> id maps
> + * to itself and (u32)-1, the only unmapped id, is returned as
> (u32)-1 which
> + * is exactly the lookup failure value.=C2=A0 As the maps never change,
> the
> + * smp_rmb() pairing with map_write() is not needed either.
> + */

I don't think we really need this comment, for anybody touching this
code it should be obvious. We tend to have comments only in really
non-trivial or error-prone cases. IMHO.

> +static inline u32 userns_map_id_down(const struct user_namespace
> *ns,
> +				=C2=A0=C2=A0=C2=A0=C2=A0 const struct uid_gid_map *map,
> u32 id)
> +{
> +	if (ns =3D=3D &init_user_ns)
> +		return id;
> +	return map_id_down(map, id);
> +}
> +
> +static inline u32 userns_map_id_up(const struct user_namespace *ns,
> +				=C2=A0=C2=A0 const struct uid_gid_map *map,
> u32 id)

Why do we need this function to have 3 arguments, when it could have
only 2 - (const struct user_namespace *ns) and (u32 id).

Then you can just take &ns->uid_map and pass it down.

P.S. This change makes sense to me, we even have something similar
already for &nop_mnt_idmap - look in make_vfsuid() for example.

Kind regards,
Alex

> +{
> +	if (ns =3D=3D &init_user_ns)
> +		return id;
> +	return map_id_up(map, id);
> +}
> +
> =C2=A0/**
> =C2=A0 *	make_kuid - Map a user-namespace uid pair into a kuid.
> =C2=A0 *	@ns:=C2=A0 User namespace that the uid is in
> @@ -423,7 +448,7 @@ u32 map_id_up(const struct uid_gid_map *map, u32
> id)
> =C2=A0kuid_t make_kuid(struct user_namespace *ns, uid_t uid)
> =C2=A0{
> =C2=A0	/* Map the uid to a global kernel uid */
> -	return KUIDT_INIT(map_id_down(&ns->uid_map, uid));
> +	return KUIDT_INIT(userns_map_id_down(ns, &ns->uid_map,
> uid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kuid);
> =C2=A0
> @@ -442,7 +467,7 @@ EXPORT_SYMBOL(make_kuid);
> =C2=A0uid_t from_kuid(struct user_namespace *targ, kuid_t kuid)
> =C2=A0{
> =C2=A0	/* Map the uid from a global kernel uid */
> -	return map_id_up(&targ->uid_map, __kuid_val(kuid));
> +	return userns_map_id_up(targ, &targ->uid_map,
> __kuid_val(kuid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kuid);
> =C2=A0
> @@ -491,7 +516,7 @@ EXPORT_SYMBOL(from_kuid_munged);
> =C2=A0kgid_t make_kgid(struct user_namespace *ns, gid_t gid)
> =C2=A0{
> =C2=A0	/* Map the gid to a global kernel gid */
> -	return KGIDT_INIT(map_id_down(&ns->gid_map, gid));
> +	return KGIDT_INIT(userns_map_id_down(ns, &ns->gid_map,
> gid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kgid);
> =C2=A0
> @@ -510,7 +535,7 @@ EXPORT_SYMBOL(make_kgid);
> =C2=A0gid_t from_kgid(struct user_namespace *targ, kgid_t kgid)
> =C2=A0{
> =C2=A0	/* Map the gid from a global kernel gid */
> -	return map_id_up(&targ->gid_map, __kgid_val(kgid));
> +	return userns_map_id_up(targ, &targ->gid_map,
> __kgid_val(kgid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kgid);
> =C2=A0
> @@ -558,7 +583,7 @@ EXPORT_SYMBOL(from_kgid_munged);
> =C2=A0kprojid_t make_kprojid(struct user_namespace *ns, projid_t projid)
> =C2=A0{
> =C2=A0	/* Map the uid to a global kernel uid */
> -	return KPROJIDT_INIT(map_id_down(&ns->projid_map, projid));
> +	return KPROJIDT_INIT(userns_map_id_down(ns, &ns->projid_map,
> projid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(make_kprojid);
> =C2=A0
> @@ -577,7 +602,8 @@ EXPORT_SYMBOL(make_kprojid);
> =C2=A0projid_t from_kprojid(struct user_namespace *targ, kprojid_t
> kprojid)
> =C2=A0{
> =C2=A0	/* Map the uid from a global kernel uid */
> -	return map_id_up(&targ->projid_map, __kprojid_val(kprojid));
> +	return userns_map_id_up(targ, &targ->projid_map,
> +				__kprojid_val(kprojid));
> =C2=A0}
> =C2=A0EXPORT_SYMBOL(from_kprojid);
> =C2=A0
