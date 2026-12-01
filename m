Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153393;
	b=L8MnBXrS75vyqEd3hyxI/jZpXrI3OLPZXVas2AE7TaKpiwQ2b0SlzLHB6Mj8mfgvurlf
	 gcItHd8yVW89HKKP3o/Ni74XUkcnSRLQofLTAzJcVqVF818wfP3cmPlMTgLV6EqROW2Qo
	 u3i+yY+KxbuO4zrE/GSpPwXnAvTg/3F9GD9dumlpGO/Zd2FQcLFnKYOGa3Efdfpc714HE
	 nU+S5A4QmyvSnEPSvRFp+t6tr4tzI7mrbwJ4XMy6k62mWgvJbCGBz1bi17sVdIdhA6ooh
	 V7LLaEsRK7caNjZU4twiT7+/KllMmWjw9Mb2X8B4ahAhcS/LHXyILNErqWzwB2erFUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153393;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KJrcDNy9lf99MCMp3Vg7r+Q2gCjYwF2jExXylRFNa78=;
	b=CJNVaU1e3D1RD8VzGFmlVshKD43JcW3NVgy/9e4lURxW+9nTrlLQf2hrps+na4wJVsrk
	 ggBCnVUz2mu+kkBfKTmyDYyyq+sWZwSmSXi12BjTHfbyYYrBepCYfVpFeONC1oB7eLL4s
	 yrHq5ho0qNcw8u0GbvXJRujqDvP99VWkhxGI+5Pzu2eDyDengqZP622BKgvByy/NBOCDP
	 yxeEVN/lION7EpYyzkie4s7i2ml99BiHnId+CHat2/f+eP5SYwt2VOOpneg3MQTez6mvq
	 uDWu5kRZiTSJtlJCMIggxXLic3X2EQ3S/o/zz4Np8qDjSSy6ANjj+tyihy7ZWcoqiqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIOGfXSv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2EE3C606A320;
	Tue,  1 Dec 2026 19:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIOGfXSv
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 435A31F00893;
	Tue,  1 Dec 2026 19:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153393;
	bh=KJrcDNy9lf99MCMp3Vg7r+Q2gCjYwF2jExXylRFNa78=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nIOGfXSvxbAr+KJUQtHdmNpfYtwtzzcwguAq9P0p5A2x5PGrxvokqmRntRRXjat92
	 CKbHtye0kyWJRbtxnl51vwNrrfKXN2/3Iav2JIBHULNrEBXjbddcdXwvLkeL/VlnNb
	 /Xbn/uYDAuDkrcf/Y1lo0q0mXjK/6fJxs3m0HXexpmAtm09AGfipNWeERr5qI9olSh
	 6irfUDORffcFzptgsxAh4WJDqEHZhKUqh4c1mRKh8AntuTgAXRDKf7zATfRjdpyfQY
	 MDYurt2iLLszomJqV9wz0+Okyh9+37r4EjiO72l/srTiHCILbTGpJ8MbPQDolPuMfI
	 ED9TCcojKnR6g==
Date: Tue, 1 Dec 2026 21:29:49 +0200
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
Subject: Re: [RFC PATCH v9 28/29] selftests/nsexec: Add nsexec test suite
Message-ID: <aw8gLX1GWGqcUI7h@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-29-jarkko@kernel.org>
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
In-Reply-To: <20261201031002.593830-29-jarkko@kernel.org>

On Tue, Dec 01, 2026 at 05:10:00AM +0200, Jarkko Sakkinen wrote:
> Add a model-based stochastic kselftest suite for nsexec_open(),
> NSEXEC_GET_NSFD, NSEXEC_SHARE_NSFD, waitid(P_NSEXEC),
> pidfd_send_signal(), userns_set_idmap(), FSCONFIG_SET_NSEXEC,
> MOVE_MOUNT_T_MNTNS, CLONE_INTO_NSEXEC, and Landlock namespace
> mediation.
> 
> Drive lifecycle, ID-mapping, mount-tree, multi-cell supervisor, and
> Landlock scenarios from a seeded choice stream against a reference uAPI
> oracle. Each case is a pure function of the seed, scenario, and case
> index, and shrinking is bounded by attempt count, so NSEXEC_SEED and
> NSEXEC_CASE replay both a failure and its minimal trace.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

I'm dropping this if there ever will be a new patch version (no need
for new for the time being, it's as good as it gets for PoC).

What I'm doing now instead is a separate project called ucellsd. It's a
daemon with libucells + seccomp_unotify runner. ucellsd traps directly
Cells kernel uAPI and offloads the syscalls to the daemon.

The daemon provides both stock kernel and nsexec code paths for the
sake of enabling tri-comparative testing.

This way can leave this patch set as it is while at the same time having
tools for testing issues reported for Cells patch set against my
implementation.

The other option is to let this just rot, which would be viable if I had
to take extra length maintaining this but with the new daemon I can
gradually improve with a low effort.

For the sake of full transparency I'll also write down the lore links of
addressed issues and add them to the next version of this patch set;
just in case if there would be a next version.

It's an asymmetric advantage but on fair grounds as it inherits from the
author-chosen complexity and fluidity properties.

Br, Jarkko
