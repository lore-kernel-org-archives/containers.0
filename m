Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796161024;
	b=eb6/MoyPA5+2wEOKgTTAA9w6rCMNWZn8404XAUQP4QwqPphE6Y1yt9gn/rFgIQg3j8rJ
	 21M5wy5jgfRqAV6SAQm1MWesdxM5OeOIXCumc7vfBcdLK+gIete2RKIBpUV69AbeT/rGZ
	 XI3+BeFLv2lzMN9R4yIXrR2JEDu92d697iErHlboZ7eZxbFwePr93THN81rNcvKtXgCl2
	 yw+0BQuz+SPuldMhWtaeNRz5SAtNm4S1QboMDYy+CCbfldkfHyzq+oFx8SEZ3VyE9hHCc
	 5frBhz6nSqgjqshn8BY5Xg/Fi/mVI5OpgyUasHJ3JRiC6VCKEFbWDndtyjH9AZXhh6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796161024;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KVbtsBvSACJL4UoAuppG8TjGJHKXM2a2m5A0O/6LKn8=;
	b=vKHQtB5XCgeN/bLB4p2hGLaI16skYHt5FbalfB6sfRRntlYB7usHqxy8X9FeeUueoNEK
	 uoh12zrxiH4AQaMfle16Swbd+5UDF9xbZlfJE7DF6DPpBme4YTvLXDwx42rzCL9vsq++y
	 HoMD17a8nvFHIejvAc7kMkXfbUj0u8uTUXBZTzNRUiQXCvMAblES0PK9Q2o9js5bNg/lE
	 sxUgo3E4eYT094pEgd6mAmoXpSWT2qUAH8tDDYNhHuujAzlr2agMwtVmmXh61NDLzTVs1
	 MGVQAcK3eETA68crpGohTbczVwwldmBh3yQh/wkFTL1yvpPyvgGzKRYj/wwMUOlF1Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiGGhy5Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4433E606A327;
	Tue,  1 Dec 2026 21:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiGGhy5Q
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 08CA51F000C1;
	Tue,  1 Dec 2026 21:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796161023;
	bh=KVbtsBvSACJL4UoAuppG8TjGJHKXM2a2m5A0O/6LKn8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HiGGhy5QT1rlRKcZqmcniEZdm9Bx60iUlyNKZa7WuV5U4+NUFaLL2Hjvjxg0QK39Z
	 Lq93BQc3XpQakyLpOLPOBbbwMoNZHZjT7QMdetIUhQrlqz5O2z43tPO7thztjBj8rb
	 254Gk4T/j/ZUp6LpGSSxsavP0uU1TRnF0ePMUsZ/eTNZUXlqkNzuMlhJJxCEH91Zbi
	 nbs/pfNUSM3KitFqH/tXERxtIUROS7kuEI3y+c8czRTunH0ukrqbfZ2Qn3PsL/+vmY
	 UhcX0DadMuWYOTtMFCuaOdYnOIi7mQiyQQEosk5+q2rG/ER2n7NrzBIzwb3W6UFjAT
	 x7YiVbE+9pUng==
Date: Tue, 1 Dec 2026 23:36:59 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v9 29/29] MAINTAINERS: Add entry for NSEXEC
Message-ID: <aw89-6Z7cNQXs_zr@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-30-jarkko@kernel.org>
 <aw86AMDZZdPft3m3@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw86AMDZZdPft3m3@kernel.org>

On Tue, Dec 01, 2026 at 11:20:04PM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 01, 2026 at 05:10:01AM +0200, Jarkko Sakkinen wrote:
> > Record maintainership and mailing list routing for nsexecs across
> > their uAPI headers, core implementation, documentation, and selftests.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> > ---
> >  MAINTAINERS | 11 +++++++++++
> >  1 file changed, 11 insertions(+)
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index c72a281a8167..9a856e611796 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -19976,6 +19976,17 @@ S:	Maintained
> >  F:	Documentation/core-api/symbol-namespaces.rst
> >  F:	scripts/nsdeps
> >  
> > +NSEXEC
> > +M:	David Howells <dhowells@redhat.com>
> > +M:	Jarkko Sakkinen <jarkko@kernel.org>
> > +L:	linux-fsdevel@vger.kernel.org
> > +S:	Maintained
> > +F:	Documentation/userspace-api/nsexec.rst
> > +F:	include/linux/nsexec.h
> > +F:	include/uapi/linux/nsexec.h
> > +F:	kernel/nsexec.c
> > +F:	tools/testing/selftests/nsexec/
> > +
> >  NTB AMD DRIVER
> >  M:	Basavaraj Natikar <Basavaraj.Natikar@amd.com>
> >  M:	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
> > -- 
> > 2.47.3
> > 
> > 
> 
> This is a technicality; not a goal - as Claude likes to phrase arguments
> at social media.
> 
> I.e., I have no opinion on this at all and any possible outcome is an
> acceptable outcome on this patch. I'm ready to help but I'm also ready
> to give space (N/R/M is I guess the tristate here).

And if the patch set won't fly, I'll discard it without second thought.

I can measure this and if the quantitative facts fight against what I've
been doing, then I can at least fail with a peaceful mind :-) I also
proactively want to prove myself wrong, and there are odds that of that
being a legit outcome. That'd be totally fine by me.

The topic is complex enough that I rather trust in measurement than
arguments (including my own ones).

Br, Jarkko
