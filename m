Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619471;
	b=yqA7pE8q+85MmZtzgm+97MagHek+z2fs9ayigOZKNm6jD4jFtZCBxIUYhV11wTlXlWax
	 VkcV8LA3SQMZZ7xeGTS2kcJYYe8wrb4W+HOaCR45YBUeHxI5NDHdBTT+GsgWqFuq8yAV1
	 GdXmZ8Wcu60huiAPbo64u7CF0UiuOWrTtXSikYDze5wrGcJrMuvoqhIwH0KW3Quzw029Y
	 6wjFmJfaftJXJa0ea4TNySYsNaNrweDNuzCwzE0NRiSz7qxhBJK81RYUOVf5PeQBWxmkM
	 CFUGOi5gxFL5VZLUh9PjnBAkk8wFoF5GdNZYwt9SDdfYkMfGmEqURPvumQILLkS/lTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619471;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x2P9+Cx12hDzqB+LR8ANY9/f4d7/J/BL/Ti4Rpc8tIo=;
	b=ohgstXYPT2SGD4StiPcyTRlJh4OV3ApWGPfxF8+NZAkce3DcSSJ2IX6+kmXwPlXQg9Ze
	 +kMGISTVlShZwa/geawrPiZ3o65B+sCpwB17zweisKHmKNLUKMU/g4i1tQ/4+gDy65Axi
	 EVtFhGlJvejFg2Ouhe1G06AlAvurhZBAIvRt+iOXDwq4CIHkUidOwffzt2IXB5d8lza5d
	 SEMwnioLTB5je8xjqZMRVc9FwRPl/eLMEFVfVupSs6eNjlrHMg1bIzwicfiPhu5s38g63
	 7SR03yOOyuLWoLOL2+JUQpvtPuQNl1Znle8P9ILchJs+jvdDxqkB2vI282ZQO8oqTLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=famTqs1I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2B9F1606A31D;
	Mon,  7 Dec 2026 04:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=famTqs1I
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 511B71F00936;
	Mon,  7 Dec 2026 04:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619471;
	bh=x2P9+Cx12hDzqB+LR8ANY9/f4d7/J/BL/Ti4Rpc8tIo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=famTqs1IO8YTvAExaKEOJo+7Q2GwWvMkSrYRi4zgJBLJAizZK3xytmzdKKmTQojBb
	 YQXH6Na563OtteIEvgRqfsdxPSXBxADg5k+qXfTNYuW8TyIhxw9qL9UVeBO8ft7itB
	 Xrfu6NmC6q30X+C5uYe6CYkDaBz6hrpRvnPAMuYufD72AsetHFQMOfFp5qsp6BBIcn
	 Algdu/4Q24yY904FaNfSDIDe2xL7wL2aPHnfJmhVtL/dEu5JuTG8s7FFKhSNR8QCxv
	 6zomWbL6JiNK0wGl8t6eWQhB8Ivv0oLd9wr367lDF3HAvTnHawMBDNnTE8HQjenhD0
	 u927dUOn+TwfA==
Date: Mon, 7 Dec 2026 06:57:46 +0200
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
Subject: Re: [RFC PATCH v11 00/29] runfd: Staged namespace execution
Message-ID: <axY8ysMsQHZkDbep@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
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
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>

On Mon, Dec 07, 2026 at 06:40:13AM +0200, Jarkko Sakkinen wrote:
> On runfd, bubblewrap assembled the mount tree from the outside with
> fsopen(), FSCONFIG_SET_RUNFD, fsmount() and MOVE_MOUNT_T_MNTNS. The trace
> shows no uid_map, setgroups or gid_map opens and no namespace setup child:
> one clone3(CLONE_INTO_RUNFD) creates bubblewrap's PID 1, then one fork
> runs the payload. This port still holds PID 1 behind a socket until the
> remaining mount operations finish. On stock, the runfd probe returned
> ENOSYS; one namespace setup child opened uid_map, setgroups and gid_map,
> issued legacy mount calls and pivoted twice, then forked the payload. The
> total child count was the same for this workload; what changed was where
> setup ran. This is a setup-path comparison, not a latency claim.

Generally speaking I've not considered anything related to latency or
performance overall (just saying for completeness). It's not even a
setup-path comparison really just pointing out the differences.

It'd be actually better to provide syscall traces of the both
Bubblewrap runs instead; or snippets of the runs. I think I'll
do that next time then this material is comparable instead of
compared.

Br, Jarkko
