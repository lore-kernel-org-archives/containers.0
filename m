Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633012;
	b=WhgZBCpcuukhy7m8Xr3CpmeuFk2KncXCZz5EgS6donLFht8YrtV1DcQHjRwu9los6Q2i
	 jAVKd9bj/W8qdDrXPyP3B0uAAx0e+MVEHeIB723Jgmp+gmyUuClJq0oHRtAat9UncpY3d
	 3wYBs4Pg+aZ0N/+PfZEYRl6azAcPBQ7bmrlW3kq9Kzklq0hFrGYAYjyqe8GeEl4TAG1XC
	 tvuYBSGpYW1QYjK2N8mG9eSl977lCUL5+zvRydiP3UYKue63cmXB+dRNbe63Zhim08Gr8
	 wOkOvfmwHBlHPZHN1THIZ2NpQlVxfde0MMHPz2liUTiQ3EXXmFlNFSGwLt703evoyAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633012;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dZfRzhpxoIyuQ9og46uwh0ldHM9hpKtsF+QOfzWNORo=;
	b=xnQLTeG792HWgOyilcB+aIs+JZXO9jvi8uz4fDv0Ya7gvUSw2LYCDvtR+yeAmB7GtXzX
	 SBBRWNYVhhtFpELtg2zKdLm/N+94iuwtZdO4VRlAucb149HtqyVyBScq7E6iuPvLYvbjk
	 +j2AaquYJQlURsN7r4sMdCylFsiRD0aWkM6G9ErwQSPn67ax3oLlNE1bK3xlmRHt0EAaL
	 5suu+y7TUn/GIwmwoEa0+B9Q3Gu5pSzQ9lrW2TgNGu93zG/OCjvuqejaFjhtwMUw1FM0n
	 Gf1ALe21wqva7eqHznmaPszY8rYy8L+FrxbuNADiq6Mn9Nvqr60GBzLOzYAzQHDo1WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SONVVEHz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CDB12606A31D;
	Mon,  7 Dec 2026 08:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SONVVEHz
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C26911F00936;
	Mon,  7 Dec 2026 08:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633012;
	bh=dZfRzhpxoIyuQ9og46uwh0ldHM9hpKtsF+QOfzWNORo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SONVVEHzJPQZXLP9bgqKYDZRDSG7r7vdtbQtx+rybPDKQqq+zlnaJOE1EYsyFeZyo
	 HB+6CWjWQn4rQJvg1VWYsYpV0OpIlr+FHdKwrFYCkO9wqbSbujZxnvbk1oeSYOeiPL
	 ZYtCzdAvx4ZELG3wxaSyyaA93ZTX9KLmwwDQ0y4jjmupZL9Ys+1Na1924ANClq/uHf
	 k/xds2BaxuixRNXlkKcs6TeNMvM28GPq23gPDACoRoCEElFTmmflACXpDnygyQRYD8
	 jljMp0q8qCBuqNuhl2HYvlttmyp0rI5e80hH4tV8iZ8fnVdoQP2XqUwvuvuG/iSpXV
	 HOL1G7Yv4YblQ==
Date: Mon, 7 Dec 2026 10:43:28 +0200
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
Subject: Re: [RFC PATCH v11 18/29] runfd: Add RUNFD_SHARE_NSFD ioctl
Message-ID: <axZxsP5AGHZ1QCS8@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-19-jarkko@kernel.org>
 <axZu2A0VqplFTLdZ@kernel.org>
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
In-Reply-To: <axZu2A0VqplFTLdZ@kernel.org>

On Mon, Dec 07, 2026 at 10:31:25AM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 07, 2026 at 06:40:31AM +0200, Jarkko Sakkinen wrote:
> > runfd() isolates every namespace by default rather than relying
> > on unshare() deny-listing, which prevents workloads such as
> > host-networked sandboxes or sidecars sharing a network or IPC namespace
> > from opting into specific existing namespaces.
> > 
> > Add the build-phase RUNFD_SHARE_NSFD ioctl to replace the run's
> > cgroup, IPC, UTS, network, or time namespace with a supplied nsfs file
> > descriptor in-place under run->lock while the run is still in
> > RUNFD_NEW, rejecting calls with -EBUSY once CLONE_INTO_RUNFD
> > begins. Require CAP_SYS_ADMIN in the run's user namespace, and
> > require CAP_SYS_ADMIN in the target namespace's owning user namespace
> > when the caller is not already a member of that namespace, and call
> > security_namespace_use() on it.
> > 
> > Add runfd_get_nsproxy() to hand the run's namespace set to other
> > subsystems, and fail RUNFD_SHARE_NSFD with -EBUSY while the set is
> > held so its members stay fixed for the holder.
> > 
> > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> 
> It's a Process... It's a Thread...
> 
> The thing is that a process *is a* container; invisible at first sight
> because unshare semantics do not make it apparent.
> 
> By turning unshare semantics around into share semantics, previously
> invisible containers turn into Holy Containers, managed by run.
> 
> This follows the same philosophy why we don't have e.g., special data
> type for thread, and retains all three entities as transmutated
> versions of the same entity.

I'd compare runfd() as a distantly similar way to solve the container
problem as seccomp() is for syscalls, and it is similar reasons nice and
ergonomic to use in order to address these daunting issues in user
space.

Br, Jarkko
