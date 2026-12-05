Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496806;
	b=Cz9H6PdNNx/fbKLFLYf18cI8NYZysvE4ECrtp4wtB6g3LvCTBtAEzhsnYUBnKiTjGbLn
	 ZPzK33BEZ7zyfekpWW/luyD3vGoC39bXkgArgpyt7NW+ov+zcuYxZdroCswmqSGV4RBaD
	 4CaQZj8RTug+549k0q6CArXaT8JufAqIdwM1yJbA+DIwK/+YNHe2QSSpUlYSQGc0rUVHU
	 MavqMRA2glG2FumdvNNmPSfu5WnnJQYxRMw0RF/cFOZsgnqKF2aPdxxDTdinijP1JbBzx
	 5yYu2z2R6eraXFe95GBLNpY6+rr+v8aMVUpEFVeALsmM3bAIRwg3R91+Ru27st2jgRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496806;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V75T2YvwPend3VFBLpgKHmF0yhx9Z0mD8l8hMVjNjdw=;
	b=42oyDFEaiNf49ha3HdtHOpxxikhvPDNH2NK0aGVbOvPQ5GLfs0jrnPBXNmRZmE8nFvrA
	 WdMlhYY8uWxedfW2MPkFdpq/icSeuu+YZON8x/8+TbyEPKmRfXqudV8o/1FeCWf6VJHO7
	 jtxxpJimmab+HU5paQ+Xt4RTExTV9GIs7xfFvo9zMGGz8KMmZqKZqO77pENNzSuZInpal
	 BLgNfW+1qeOV7P9aiixHKm5KgSaw6RyY3+fJcI6KkcSoonZPaa5qqeGILvJfcO25JsBb9
	 rtFxyQdYL/E4DbY6UdMtO+T+NKmb9jrPWPmUhIALb6L2izjcR87DXFRML+EKEzNfmRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IP6irW8W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5623C606A31F;
	Sat,  5 Dec 2026 18:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IP6irW8W
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 414A21F00936;
	Sat,  5 Dec 2026 18:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796496805;
	bh=V75T2YvwPend3VFBLpgKHmF0yhx9Z0mD8l8hMVjNjdw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IP6irW8Wbp233dgAiK1EYFxVo1OCCSYwBjmzzNjloO420ad7RwG4mgJXIkunFT7ly
	 FAdmgtJchm1Tt94NrO8KHLNPsOEF74jGeJg7E0gi7sHi7MfpjXM6pytGUYEvDb8TLM
	 pVZcW1P+aJtZHQTQgEWVz6XjdRq4AsuDff/CXVTR66yNAVAJXrJmSZbK1yNKczRmW4
	 gry8tDOhFI8X4LKMdBlvKe6yfYqKdYIZ86huLmrfWaJRSdmnktp1S/xVVYqMOJbvlu
	 mPBoCqJ9L2QVOvznHvjMJuxDcVJPZ7XEKN80X8NLkdt1wyjYYAgCQF7H12GHbV66db
	 VHZMj1b2UVm0A==
Date: Sat, 5 Dec 2026 20:53:22 +0200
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
Subject: Re: [RFC PATCH v10 00/28] runfd: Staged namespace execution
Message-ID: <axRdou_LGQ0L9RCA@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <axRCTbaneaPNOEBz@kernel.org>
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
In-Reply-To: <axRCTbaneaPNOEBz@kernel.org>

On Sat, Dec 05, 2026 at 06:56:49PM +0200, Jarkko Sakkinen wrote:
> On Sat, Dec 05, 2026 at 05:26:05AM +0200, Jarkko Sakkinen wrote:
>  > v10:
> > - Reduced to *SINGLE* new syscall.
> > - Rename nsexec_open() to runfd() and update the related interface names.
> > - Replace userns_set_idmap() with the NS_SET_IDMAP ioctl on the user
> >   namespace descriptor.
> > - Drop the in-tree nsexec selftests and package the standalone ucells
> >   runner in the Buildroot runfd image.
> > - Include the runfd kernel-doc in the userspace API manual and register
> >   the ioctl range in a separate patch.
> 
> LSM pollution is the next potential target of redundancy now that
> syscall pollution has been fully addressed.
> 
> At least these are low-hanging fruit:
> 
> 1. security_runfd_free() is redundant against namespace_free().
> 2. security_runfd_share() should be replaced a shared hook with
>    Landlock, which already contains an equal hook.
> 
> I'll address this and then I don't know i.e., need to see first 
> how LSM surface appears after these updates.
> 
> My goal is to squeeze this patch set around 2000 LOC but not
> sure if that is possible :-) A realistic bet would be something
> like 2300 LOC of added complexity but let's see how this goes.

After:

	85 files changed, 2446 insertions(+), 267 deletions(-)

That's ~100 insertions of complexity reduction.

I'll look the remaining LSM surface and try to see if they can be
tackled; or do they stick. Less is definitely more here.

Br, Jarkko
