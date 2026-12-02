Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206516;
	b=SNGBhTtXqcZKo7Hc6aq0ntjFDFyK4BgPbTi3/AqXk+0hzZm1ctc4skbHNKdQu2H8TGi3
	 kIQ+FZkgKGkS6eIQIQEjQvwd776kacGVp7SppqM3Bk1OK3epny+E+UvE6x2hbuPU+95eg
	 TmQFOwlCImurPBIacFqR9Rg27fzexyblN3SQkDsdRCsA8K9PylNALgLDum/APmFfAu4d7
	 UZkN5hT0q1M9/sgyWPAh+N3LXhjOMrPdG5DS2sdrdla8G+Tiup8DMVPSh4ukEVW4S5ROw
	 f7c6CQOx/VGASzCUYHt1oxK8WYJZnSkDKi5ucKheQ2nOi9oU3XSq9x93uehUad+0Sfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206516;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=txFktaLGDL4/cLLCBJvcOWs1csANNzwnme5ZuEHX4oA=;
	b=2aAtzRVhVATWFdRunbyy4+IpeSvCEs9GnUsU0MMGW1EdzrJgZziGTSIolTnd69K54J2P
	 czhC8UdY4aJxPL+8eN4qv84/8DaNNnQNnqhv82f7BFqY4yBlJigh2Q5Xvx0dH3Rerj5/s
	 T2cvh9foqTDJwaaO3YmuOBRKiWnHgec3t3jTS0x+9f+hK+/xVCzsMlMkqx8I5wvcUulrC
	 MWtSYy3+CnvBVC42zkUepVMhuHneSt9G7kbn9dzUMJElDfblRqvghSEi32vBgseBpSxed
	 aJtVFS1vwMAPRBqjeZOQZI9DtHYATQsPwsmvUegvtH+6LAQGlHOunBCHnnbzlRufoyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZoQoS6C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 66A61606A327;
	Wed,  2 Dec 2026 10:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZoQoS6C
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id C0B471F00897;
	Wed,  2 Dec 2026 10:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206515;
	bh=txFktaLGDL4/cLLCBJvcOWs1csANNzwnme5ZuEHX4oA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CZoQoS6CYB95WtAs9ehes1txF5dQ6LU8TIslkreKaeJEH0cfVWiScV61RVgc9LI/O
	 lFOUBf8jrfb8r5mV//gvsU7q09ZdNLaGPBWA1l1u5sbJCEJSzCWs0zdowO7X8nO5pz
	 q6HsRGcRL3vrE03XFuTRVJmipW005GKIdwohHKjDQhWKF0tqYA74JsB3VEzen6E+HF
	 gZ4XVvRHL74KH5ZtHZrRnw9A5ym3ED2JuthXHlf3+iRNhwucHzweN4ZXJToL+/yv0e
	 w84FRyrELWVkR/AUBhhFHyLnpyHb4enJKsmDH97gAXM8HDffyANOtR8qz7lxdZKbBE
	 4Gp+KXDJ8/vzA==
Date: Wed, 2 Dec 2026 12:15:11 +0200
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
Message-ID: <aw_vr8pSdPtBupK9@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-30-jarkko@kernel.org>
 <aw86AMDZZdPft3m3@kernel.org>
 <aw89-6Z7cNQXs_zr@kernel.org>
 <aw_uHbrZwtRzu1s5@kernel.org>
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
In-Reply-To: <aw_uHbrZwtRzu1s5@kernel.org>

On Wed, Dec 02, 2026 at 12:08:45PM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 01, 2026 at 11:37:04PM +0200, Jarkko Sakkinen wrote:
> > And if the patch set won't fly, I'll discard it without second thought.
> > 
> > I can measure this and if the quantitative facts fight against what I've
> > been doing, then I can at least fail with a peaceful mind :-) I also
> > proactively want to prove myself wrong, and there are odds that of that
> > being a legit outcome. That'd be totally fine by me.
> > 
> > The topic is complex enough that I rather trust in measurement than
> > arguments (including my own ones).
> 
> I ended up doing a trivial and non-portable wrapper called nsexec-cells,
> and instead of deleting kselftest, I ported it to use Cells uAPI via
> in-kernel syscalls. The commit was renamed as
> 
> 	"selftests/cells: Add Cells test suite"
> 
> The code for kselftest shrunk to about quarter of its old size.
> 
> I can run it either with Cells-enabled kernel or, with nsexec-enabled
> kernel by issuing:
> 
> 	nsexec-cells tools/testing/selftests/nsexec/test_smoke.sh
> 
> nsexcel-cells traps Cells syscalls and sysfs using SECCOMP, and
> executes syscalls I introduced and pre-existing syscalls, such as BPF
> LSM shenanigans, which is a sweet spot complement to what I've created.
> 
> I've now peaked the source code of Cells a bit but it is not comparable
> to my code.
> 
> My code is not specially awesome kernel code but I mean... Cells is just
> across the board quite bad stuff. There's no other way to put it.
> 
> It's now so that I finished the job; and Mythos finished the slop.
> 
> So we'll wait for it so that we can let it win this artificially mounted
> context :-) Love this reality.
  ~~~~~~~
  contest

Freudian slip ;-)

Br, Jarkko
