Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045986;
	b=rhCTaTTQseRfFnXRcdbagGt34lg9f8wxsU+a6ZEtHzv2KIXEIWvjKe7vrEH7hSSVuqIi
	 aex6PfDWsAfjvYC2lGzqi96hMPxXPjA30Jp5bwLPrsnX0vRPJ7O9VO3tTTmMHI21CyFcg
	 6Lc2gB5G0iNt5FXV1W8uX/dzXt3w4gYSMlvORXcr844Xn5xJeMFxt5XXilwVJMEofK1Hy
	 uWxEQPUWPaFtSxMxlk2spKybsPIxI4FjhBFu8ymS3OYipl4WUG6ycjIppTT0GMcOAtp0W
	 FtmB7yyWax42x+x1MvJMDRW3CNujw5CPRJGI88uzH9QBQXo5gP4ZUtyZ54VB2iw+X1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045986;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=R0O5l7pVmxm0oYwB2OfWrvhRKZ2P72SIgkp1W8fUE6g=;
	b=E/33O25WE0C+mwZ7iupN3v/kV/ZOmRDuWkizoS9IJkl+m08sPa2rDdrwL2w2daUHiRL/
	 qy1N5oxbNrj4LLNxB+C88Lrv2ktVkqW0ZusyqEJ4p8FkmKlyQ253OdaBLX4ueXzMVCVNO
	 eONJXj2mqKT/MZQQzvlNwbidpXkMlVI4BStC2/RHsTcBUJRGNXqo8rv7hMxPN3+CtNi00
	 mnxqQn6pkLTjdOnnZ3M2KaW5MmuFsr0NASG2XFSBbMHOG9FPOvXxPSH+uz6MzdbEyHNGh
	 8KsvsKkTpSFDALvuAFnYGgp6q95FISLZiazOGI8CtGLYj5A7dXtYXf83f4Ma+A72xEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyJlpfS5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB41B606A327;
	Mon, 30 Nov 2026 13:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyJlpfS5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5AEB1F00899;
	Mon, 30 Nov 2026 13:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796045985;
	bh=R0O5l7pVmxm0oYwB2OfWrvhRKZ2P72SIgkp1W8fUE6g=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=hyJlpfS5DxIp2juq+9DGu/GU5z8GprQqB0GWGoiT4z6m/GZNVGlsWJoor5MabXbmE
	 jZy98ZPPM6wLhdu0wa1CjmjepQ5U/gKRtXTF9xdxINM8uR5X19tejQh3TJRnokzZpy
	 UuOu06ivFD1u+uAy7pr0IFaDI3yMoFNXFBwJ6/JsPwJ67afHj3uO+s6Z3w+5ggaEJt
	 E0WiSXpZOOhSKgDisMUI2MJ2DLXHhKZvjtO0bmstKQwomgVnD3V75njMmr/hQ8vaHG
	 TFJ9Xl09uydlU6JGSN+rpQsKJsmmTHbaYFFXyQGoOhudhJqrAQKPBUm4VQRV3MA4aW
	 NV4mNXiSaV2Vg==
Date: Mon, 30 Nov 2026 14:39:35 +0100
From: Christian Brauner <brauner@kernel.org>
To: Andy Lutomirski <luto@amacapital.net>, 
	Andy Lutomirski <luto@kernel.org>
Cc: "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, Jonathan Calmels <jcalmels@3xx0.net>, 
	Jann Horn <jannh@google.com>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	linux-fsdevel@vger.kernel.org, linux-security-module@vger.kernel.org, linux-api@vger.kernel.org, 
	containers@lists.linux.dev, keyrings@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] userns: introduce capability bounding set for
 user namespaces
Message-ID: <20261130-panisch-betreffen-gehasst-54fc826abec6@brauner>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CALCETrV=zSxb6sgA08DLiK2bQovdMEj9ycG=Cc71mLn2C5Pgeg@mail.gmail.com>

On Fri, Nov 20, 2026 at 09:09:47AM -0800, Andy Lutomirski wrote:
> Define a whole new set of privilege bits.  As a
> poorly-painted-bikeshed option, I'll call them eprivs (for exposure
> privileges - it's a crappy name but at least it's pronounceable).
> EPRIV_NET_ADMIN: may use traditional CAP_NET_ADMIN abilities (all
> CAP_NET_ADMIN checks will also check EPRIV_NET_ADMIN)
> EPRIV_FSOPEN_VIRT: may fsconfig, fsopen, etc a virtual fs like fuse or
> tmpfs or overlayfs.
> available, and that my epriv proposal captures much of this but the
> cap_userns proposal may be too coarse-grained.

I'm rather skeptical about this. It means yet another set of completely
new bits that will have to be checked all over the tree. Some poor idiot
(aka me) then has to keep "may use netlink at all" or "may clone a mount
tree" meaning the same thing while the code behind it gets completely
rewritten. So especially for the VFS part I'm very very skeptical. I
would absolutely consider splitting various mount operations off from
CAP_SYS_ADMIN into dedicated capabilities and I'd have a pretty good
idea of what they would need to be initially. But new "attack bits"
don't really do it for me.

I don't think that plumbing a bunch of separate bits on top is going a
good direction. I remain confused why we would go down that route
instead of just breaking CAP_* bits into finer pieces and massaging the
codepaths accordingly.

New bits don't magically make the actual underlying problem go away.

But I really really want to merge CLONE_NO_NNP. But please call it
CLONE_CLEAR_NNP from the other thread. I merged CLONE_NNP for v7.1 and
it sets no_new_privs on the child, so CLONE_NO_NNP right next to it is
going to be confusing.
