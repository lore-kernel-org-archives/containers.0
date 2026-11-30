Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065206;
	b=xmSxONHDnTUw0ZEpGvXHwF6sg31SEbPuSq/+vEFCbqZA5T69EkBeLE/JlandDWPV2WNi
	 abI9qLGovL8Jxi0EEtAKhwLsjewDtuJW4E38ZBpEpK3kJn5cfk/f8KCXixFxAb3jjpvgo
	 b8BadFvSqStcxu7vWZI898tORcp81S3B3N96epSSPfmHD6NYwfhSH0vAMh8/9RYh0PsvZ
	 JSwtJJ1dOYjetVMFrBTZjLNbVTNj1/z1bSnoKTLBfuq0NuwsZhNrqaKsYFJ3mMk1QrY5b
	 xmR7quvBwZ/Ws3a7Xp2VV8eDaElfbJ1x78a+34aYFljOUAnfv+hTDZB3SbN4Hg7Wn9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
	b=BjJL0PrpaMBVU1DDwZIKLP9VgOxjZuDEnrA5hnhAz1CgOXkBeiEMKBrNDVe3tT4Y5TmX
	 8Mcoor/Ug97xJhFfnEifxPJXgDlBxPDj5abFuhqLiWniJkttZ9OkBy91rxjgD6V5FftHk
	 udxQ75SrONMWK3X5cXR74Nls0b6naG5tOhnaH8V3lHWQEntMpDagCC1Z7hLh57tQBm3UK
	 QLuHjg+xvtkuCR7BoUR9MWDH8p/3zFKoQ1POZmUbuU4VXalF+pkUoW2V26i3JcGpznbpX
	 2THwwDOrkzqnJs7e8Nkwp2Xv0zVpKXId73ERyveG/KeA3Zj0blh2R7d+rQUUk8UDnhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF59606A32F
	for <containers@lists.linux.dev>; Mon, 30 Nov 2026 19:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF59606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso10348306e87.0
        for <containers@lists.linux.dev>; Mon, 30 Nov 2026 11:00:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065200; cv=none;
        d=google.com; s=arc-20260327;
        b=pmrii0dp8celQrDQOvYeqNkxZSC+hB9D5mt8ddU7aA2eKxwdB2qmHdzQLPv4VxCgyn
         YMnIFiCeumBhnJHyOu+1vDfz0oHpSBt+qqDkOmRc8KM1KvSpuQDm4tANS0qk7mblRPYL
         4RZkZir68SwwfUrB2F/gyE+5FNjSEKwDcdDlslJ0draBY+Kx2iTQLcT27jnRRQriklJ6
         etSOgwmi5lXNsl3UQKDCSC1nB+drGkYcaUBFykWw84rnpihKVQZJ84ai5sg9kGVQOWmP
         lEamu3OdUl6EjeblbwtTbAFxUnOh5Ygl0FWsTI+kbYxnYFT7H5e1RGDi+K6OP0b5jsAJ
         krJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        fh=DF5C4VoCIJvSlJrRcx0zfmP1gxy9wwZvZTpan51QKG0=;
        b=KqflwxJA6PZYRxFT/DB41BanKfLfLw6eUpMhhea13M5Oj7kjIG0MEmDj9wscy3s3GQ
         1yupdGWyunupmapyFs9oKJjUoquSpCmIpSzEZ0Pt4bBnOymYmEkucxKsJcd2rek62JMc
         XsTpBBtyyrd9SX877ZnsWkWcRcOqxX/EF7blJp/j1vikQ9vUhZwTMK1FhUgdUai6JRYY
         WfaMF1qBsnP3+cxjL8DWPftDKFTkxBL9lIz18lUqgP/EuUIMKzmdcvGi/QQodVaboAQD
         3Ptj9N56bj5YS6JCjgBYzexBmQzrMHL2Y8enCHUsa3E8cnv7hQxYbl0pPZs2ML/cT5yo
         b2iw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796065200; x=1796670000; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        b=DGp3RJj28REbJ7DEdgXTN3heeO4pB/Nz5fsv9r1WNsM4ISd5qdLH9kMXVAq84In51U
         dJ2mxY4J3a6uXnrf/3Msm3dCgMT3LWUsJPQq1mBhgSzzIJBD2WanQYZJHgWy9oaboe/t
         7BSmCRAuwXv5LS5vFJIlh/1vCjdLMZpxd8ZSlwgLU+hQabDDR8Hs2c26bTt2dQ56Ty7L
         2A1H1V2ybNeG0m2VcsdjfK7/WKyV+fWmEnBuEHCA5lO37Mv++tjwpf1GtcYQNiihQcoM
         U77bo7vn3k7+LFUo5Sq/apDgt9ia4zC9qxF7p4l/lQ6Zx55i2aFCcpvGgDn/VekgLFNo
         KP4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065200; x=1796670000;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ovnhcvtSDL08acaqYFlRmx5Kd6ywXY5p1ymigWYZhRs=;
        b=DKhJ6vQs2FE0wzWLIb4gGdpQvyum79VOy/bLdYfiBnPNwMmiF9e/JwpbTOmsLXeh5t
         vkw6g6Bq6MmgwA7g9ds63lw3J6qGYTF38MHeg5aeKSu9NH0uNTFU4YrLPBPSNEnrtPFo
         OfSxYtoeSzh7Gc8IzfdXgl5x4bP0tI/T/Q7p3+7GG2IfpnFupGaBH+3VS/BvTG7ffz/1
         5zYKrpS7E9XJHQBeSMPYvyicnkCoTZwL5Cgn1jwiRuS80a+IXwTCGteEsVMZkVbcy4Oa
         yK8QNnUgxH3PUANT3Ctg3qmVRlg5T5+eH/C+21N0g5kdza71QICgEQwhcw2AhsgHNR1W
         1czw==
X-Forwarded-Encrypted: i=1; AL+hErEvmXwEinnP45hhrvO8c5COBZjBeVmDzeWnpmxjdRjqU2rlSOpeGJPNDbtx90k+DPwdkCdO//ku+gDu@lists.linux.dev
X-Gm-Message-State: APuU4Z+OiLHTCo5ih1BsOXbQNeyv9TPmefRrMy1xUUtl3lB7XVnp794d
	VtDh4RgPho1l8spXV1fYp+zCIT8AdTUWTkLwZCIUXef/9aPDH+uizqYM4fDJWWz16r70xw9Hjr4
	rjV+p/AV+c1JpuQ0m8pVj8O6VJUjk75WQpRJ+1VWb
X-Gm-Gg: AZFdTZfN1Pp5bDQ75kIPp91Akz4MK3tlaxdQ3h2LoW+yLGrUF5duztLd8GFnTDv+iYG
	uR2XeZJuXyKe1A5K5xu70fQ/cYKEHLKGhTcG3MP6S5TUByWMYXAXiRvIEDjZ35QQJTK4k6N/5A5
	SXmwkZeAquLHO0ZWSl6sJoiLdibzBRpWBXlPjD2K6JkrkIOnk8Ib98sJxPeYqzsDBbUCS/arHzM
	IU+cD8rR2zK39WeeUr4+MjHEyWI4wmIsvVBJRnm9XTNe6bsXpn2B5NkP7SmfF8jOPkCXJkVYqmD
	toy+OUfV0hejFQ3LHFMD3viawx5qP0fAg+NK/7mRP6Co+Y4I+JWdfhwEZC1FBLVF86lgfAyOjmc
	RVMmcEoveTrUjiHUTSQc5gQuzn84HyFAcBlEe
X-Received: by 2002:a05:6512:3f0c:b0:5bf:b22d:bf30 with SMTP id
 2adb3069b0e04-5c1bc8466b1mr12059552e87.11.1796065199611; Mon, 30 Nov 2026
 10:59:59 -0800 (PST)
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CALCETrV=zSxb6sgA08DLiK2bQovdMEj9ycG=Cc71mLn2C5Pgeg@mail.gmail.com>
 <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
In-Reply-To: <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 10:59:47 -0800
X-Gm-Features: Aa3M54r7TqyfX9Nbj1U-RY5BLpaEuHTu_WeFEQqMym5W_iCa_Jm4TZTy_nuPGHs
Message-ID: <CALCETrVWx-AmSSSqe8CBRHKaRXYSyiquboRgP_d+7KwNcNFRAA@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces
To: Christian Brauner <brauner@kernel.org>
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[replying twice because this is two different logical threads]

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Fri, Nov 20, 2026 at 09:09:47AM -0800, Andy Lutomirski wrote:
> > Define a whole new set of privilege bits.  As a
> > poorly-painted-bikeshed option, I'll call them eprivs (for exposure
> > privileges - it's a crappy name but at least it's pronounceable).
> > EPRIV_NET_ADMIN: may use traditional CAP_NET_ADMIN abilities (all
> > CAP_NET_ADMIN checks will also check EPRIV_NET_ADMIN)
> > EPRIV_FSOPEN_VIRT: may fsconfig, fsopen, etc a virtual fs like fuse or
> > tmpfs or overlayfs.
> > available, and that my epriv proposal captures much of this but the
> > cap_userns proposal may be too coarse-grained.
>
> I'm rather skeptical about this. It means yet another set of completely
> new bits that will have to be checked all over the tree. Some poor idiot
> (aka me) then has to keep "may use netlink at all" or "may clone a mount
> tree" meaning the same thing while the code behind it gets completely
> rewritten. So especially for the VFS part I'm very very skeptical. I
> would absolutely consider splitting various mount operations off from
> CAP_SYS_ADMIN into dedicated capabilities and I'd have a pretty good
> idea of what they would need to be initially. But new "attack bits"
> don't really do it for me.
>
> I don't think that plumbing a bunch of separate bits on top is going a
> good direction. I remain confused why we would go down that route
> instead of just breaking CAP_* bits into finer pieces and massaging the
> codepaths accordingly.
>

So I think there are two ways that my epriv thing is different from
cap_userns.  On reflection, I think they're actually sort of
orthogonal:

1. My proposal is completely decoupled from userns (aside from the
fact that I suggested a bit that affects userns creation).
Specifically, my bits don't have the complexity of being tied to a
userns and don't have namespace-related evolution rules.  Instead they
are simply a task-based upper bound to the privileges that may be
exercised over *any* namespace.

I like #1 - I think it makes the API simpler and it makes it easier to
reason about them.  The cap_userns proposal could be switched to work
like this, too -- there would be a cap_maximum or something, and
ns_capable would return false *regardless of namespace relationships*
if the requested permission is outside cap_maximum.  (I'm not wedded
to that name.)

2. I'm making finer grained capabilities than we currently have, and
they differ in a couple ways.  First, most of them split existing
capabilities into smaller pieces.  Second, I think it's valid in my
scheme to take an operation that currently does not require a bit,
make it start requiring a bit, and default that bit to on.  I think it
would be confusing if we added a new capability that was default-on
(included in cap_ambient, etc).  Third, I'm actually doing this with
EPRIV_TUNTAP and EPRIV_UNSHARE_USERNS.

If you have a way to deal with #2 that is tidier or more maintainable
than my proposal, I'd love to hear it -- I'm not actually thrilled by
the idea of adding a whole new kind of permission bit.  But I haven't
thought of a better solution yet.

I don't think that, say, splitting CAP_MOUNT_PROC_NOTPIDONLY into a
new bit using the existing capability system is straightforward.  I
suppose we could say that CAP_SYS_ADMIN also grants it, but then we
have sort of the same issue as with NNP: there is lots of existing
code, including things that will live in containers, that wants
CAP_SYS_ADMIN and won't know how to handle having only a subset of
that subset does not involve having the literal CAP_SYS_ADMIN bit set.
(Even people's fingers typing --cap-add=3DCAP_SYS_ADMIN will get
confused.  I even have a script that does that for reasons that I
consider to be utterly ludicrous.)
