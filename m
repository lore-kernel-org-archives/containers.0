Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625839;
	b=lG3/qz2DPImWi9FYeLHus2l9rLmOAMbJu3lPJLMe//6DGT+go8U+fMBXK/KB3YpkgspU
	 d4JzjuNQ3yCwg30YjaL0Xpi1egepNv9M88LPFFjFM5IMFu8xETtK2vxlrxpIof55HlN7c
	 AbjHlec7nBDEODAyHmL228HNo7vVo3L27+OVr849/Vx1TtYHBJ2K5SA/ifNCsr3YSC/Ot
	 kLJ4r0afpqQXLky/00vfEvGmdcuXQWSccJ6ztg8a33saNb4dSaQp+OnI6Dqn94dpeIc9+
	 WnzuLkcAsA9V87MBFgf0Mzbq1Rn3Bz1otZOCb4tTPNINm4bdjz7dL/R/jcnBUVQs1og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625839;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TVc/vko3SvhUSEx6KeVclZjY4NiPxN/utpYT25FfE28=;
	b=qvhe0Ewc4i57nvnmWd+vwAN2IEk1LQny44wTknEtlGb74MsqOt4p15HBKVetsRO7MSy2
	 V871jWNKrIEngTynwzJjfZJphPQOVuRQ9J7KLG8OcEqL5q6n1uZi2GLE1FLKqY6xHvV/k
	 iiMblx9QgcS8Nf1nxxk4yPStfPWSKxjWgbpN5Pe0Z/r/Rvpj5zSMSPUccW0ci1Nu4fkVa
	 uw1Dtk6BMK6C57mVHh1+5pRFiRn1zaQYDjBvnLuxriPGBn3H1/olB3yiV7FKb4ZvztXXj
	 EwnArevkybxGH+bYF3cutO1vGcSCXaHzB6AULeFDGV2va3bWPwXMbjQIbVUbA6N+uqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3fZP9xu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 19B93606A31D;
	Mon,  7 Dec 2026 06:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3fZP9xu
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 014ED1F00936;
	Mon,  7 Dec 2026 06:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625838;
	bh=TVc/vko3SvhUSEx6KeVclZjY4NiPxN/utpYT25FfE28=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q3fZP9xub1KcONYQnv1ttGD27I5rxONcqTpOzDnOZNiia5L/TO7ISZxXFWCRUSmom
	 1bYwWH7o/EoJsqnLyKVkRtPTTc42wwy1ZY6tFlxb0ha1+Rfmzgxa/Tx4loHAsAyKRl
	 5JiIfdZVGvjcD8efAbkKRMOPRVaZz6MqSP8Kc9blghzPNjN8XlEhlwXFFM00u2qUKT
	 V1NdSGC7uE0qvR0zONt/JkAV+cme9UozgYA3lbn3U3h2dsvE6ymYOSsSOKEbvA8aD8
	 lZZECdwKyTFbCB7YdcDYQ0FcmOoJIcPEeyba2WcW1BU97xYKlvd0lQ3xs6UXowLMai
	 f2Tjg0zEjtXsg==
Date: Mon, 7 Dec 2026 08:43:54 +0200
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
Message-ID: <axZVqmI4W_TRE9_j@kernel.org>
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
> RESOURCES
> =========
> 
> [1] https://lwn.net/Articles/780364/
> [2] https://github.com/jarkkojs/systemd/tree/main
> [3] https://github.com/jarkkojs/bubblewrap/tree/main
> [4] https://github.com/jarkkojs/podman/tree/main
> [5] https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/ucells.git/
> [6] https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd-test.git/
> [7] https://lore.kernel.org/all/20190217001152.GR2217@ZenIV.linux.org.uk/
> [8] https://lore.kernel.org/all/20190217001440.GS2217@ZenIV.linux.org.uk/
> [9] https://lore.kernel.org/all/20261105-b4-cells-v3-0-bc9095937a84@toxicpanda.com/
> [10] https://lore.kernel.org/all/axYge9SX8wyIr1Bn@kernel.org/

Bubblewrap, Podman, and SystemD are a bit too correlated targets to
derive any conclusions. Getting any of them right gets two other in the
ballpark right.

Next, I will patch Chromium's sandbox [1] and try to get that working
inside a Debian VM. Getting Chromium right gets most of the Linux
desktops right; at least in the ballpark.

If the Chromium trial is successful (to be seen), the combined evidence
will have full end-to-end operating system coverage.

[1] https://chromium.googlesource.com/chromium/src.git/+/master/sandbox/linux/

Br, Jarkko
