Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160004;
	b=3ZHw8NTzDtwW9ueoF0ErfoWoMAQsVKeq4Nb2kP+kWJfxxUaqBQQi76LFqPbPbySgfb2O
	 wKa9/SRtEzp5pjhI49nr05Y4pFtqqQjhBmKE+33VpCd1wd5CLLAynb9sS4oPTu0Pp/i6W
	 FA7gU6+PfGjoVwSGu1XsAgSzIpMN30zwvf6wNC6o5+q62sjdipG/K6vH9j/6pgYAb1QRd
	 akPIoBq5toAiVNYDtxeZiA+KtpeWuR24ovAaS5oZ3H/winxMAmUCSAnq1lSOqp2+hx2IH
	 /S+B3A69v5VrJm1LGAa70ZuWhRnG8UdbEFNDLjDUBskvdXPX+86j/rSg9oKhtXoYNQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160004;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bvFCxj8hEHBOhzSINksUWrjDXmRKqNn0gcUYV9Mg13Q=;
	b=NC46MdBtqeWE4hGkT48YfgNBcgsEoldxvp+YeM1djuk0SNucU8ZPWQYuIMcmwZYNc3y0
	 UUdH7JpC8tSE5/V9DRrG72jBcWCbC3JbpbxkR0/xAEEz0zmwCPYq/2la3/XK9nqi0ZnI9
	 Ng8VEDSokGlhhS1Bj9XT2iw7QSTmOG5Jqu9jaANU4JnM2SDkIKvekhYLRW01iVq8Int9r
	 ca6kiUlbXEtkgGKYotOsOSbNB9uJ43uCNpNR3HYRf/fUbcIVqcQobllLcqFqhEMuXjO3z
	 gy15GbOrJojefS6XCdeE6uQUVAi8UqZWod/d5fpYckSGWl+w2pNQbLupCKPGmdhQW5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUiKbjZB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BD01F606A31A;
	Tue,  1 Dec 2026 21:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUiKbjZB
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CF2961F000C1;
	Tue,  1 Dec 2026 21:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796160004;
	bh=bvFCxj8hEHBOhzSINksUWrjDXmRKqNn0gcUYV9Mg13Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JUiKbjZBBHY0kegg/FnC/TfvpOOcmNCEXeQDKqAZnOlv5xtKLQNdmTiCINB3QixDh
	 QjEly0Oc3TVKGOD3V7tFWXjKUQw5nW9U5uizbZJQxls7g6FPCXHp5lDhfhGe5VbMVL
	 e3gRhaWaavywqeqoCpfZhzXcGsOoRnfXsl55G5NqLzk7AZhpgJPFuLZkJgaTaUfZ1l
	 +jpD6/SgfD1Cb2+smkjNO+/trHK1bsfpXCGn0mtBPvI3X/zzKmT7/Jj0IEm1g6I/uC
	 nwMi4rY1NkKEa+ok9lK5GyMOSSIgkTeG35ZV9dgr7TwA/jpcv8lRXOsu8bko2cXSSR
	 roUyTR6bdT4kw==
Date: Tue, 1 Dec 2026 23:20:00 +0200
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
Message-ID: <aw86AMDZZdPft3m3@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-30-jarkko@kernel.org>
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
In-Reply-To: <20261201031002.593830-30-jarkko@kernel.org>

On Tue, Dec 01, 2026 at 05:10:01AM +0200, Jarkko Sakkinen wrote:
> Record maintainership and mailing list routing for nsexecs across
> their uAPI headers, core implementation, documentation, and selftests.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> ---
>  MAINTAINERS | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index c72a281a8167..9a856e611796 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -19976,6 +19976,17 @@ S:	Maintained
>  F:	Documentation/core-api/symbol-namespaces.rst
>  F:	scripts/nsdeps
>  
> +NSEXEC
> +M:	David Howells <dhowells@redhat.com>
> +M:	Jarkko Sakkinen <jarkko@kernel.org>
> +L:	linux-fsdevel@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/userspace-api/nsexec.rst
> +F:	include/linux/nsexec.h
> +F:	include/uapi/linux/nsexec.h
> +F:	kernel/nsexec.c
> +F:	tools/testing/selftests/nsexec/
> +
>  NTB AMD DRIVER
>  M:	Basavaraj Natikar <Basavaraj.Natikar@amd.com>
>  M:	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
> -- 
> 2.47.3
> 
> 

This is a technicality; not a goal - as Claude likes to phrase arguments
at social media.

I.e., I have no opinion on this at all and any possible outcome is an
acceptable outcome on this patch. I'm ready to help but I'm also ready
to give space (N/R/M is I guess the tristate here).

Br,i Jarkko
