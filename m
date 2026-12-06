Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532797;
	b=Qtve2wdX/mANT/agVXx6W1kuZYnNoEOjO3KDj5utD3oekEpqGmjujy/ELFFTrvSB0QTk
	 q+rhS+cF7Npj87dVWkpeUfPDbS3FbAt5bvc0wYJ2frJSoh7maPwTOvGk/5yQXnGTFXnrG
	 VBR6cjhX+f7BdgvKlZgk4uXD1T7egQ95qeG5XnjOSyEdk+ls1+qBEXmrox9deTVvgtfcl
	 vCZA8izadluooaVo/soqvE/I1+jm0wlr6OBWXqTXfx2N41+x0ysE9b5OFwMG8w4K5l9Bo
	 zMjYvGr/n4ja61NGeWcY5NPT7oxD26Unm2XKCVm9hyv8fde4NxbY4mu6Qge5awTK/Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532797;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cB2ved3NRrgjHQrTk9ccc7QJYgnh2f4VQlcCylO9rVQ=;
	b=hZMtg/T+1+yHm3X8qaoRsOngQrfr+ygMIE3eY1Lqk2b4ob2gRrLxtCK8O9yZFF1PlXmE
	 N6b4TgRomRnycdLm+Y00yDsjcYDQNJESLC/fFKMzTYJjxRd4yJlmJKJkU3LDv5yd0mQjN
	 cv31qUDCO5ZB4bmSXf+LevvRJYjReC5raqty+biy/iSw8IdqJ/ZY5OfcgRv6/+a9Jd7r3
	 YnpBV/+8ofPHuK1KvNUhHqjxp4SebRFDACHt67JOcOChDaaVuvCcGLSdjaz1oqgOpoVP9
	 w5tGnKzAB4RvrCA4bhu2aybcvqKzLJt8A24Q0ORIqDXiYPb6GLGAtsjorHKxzPddmFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9op2LXj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B6C75606A31F;
	Sun,  6 Dec 2026 04:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9op2LXj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 857D71F0092B;
	Sun,  6 Dec 2026 04:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796532797;
	bh=cB2ved3NRrgjHQrTk9ccc7QJYgnh2f4VQlcCylO9rVQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U9op2LXjIQ86QkSu2Y0Do1G82CjBBE4b/PIJTh0WycIeRaEltf5bI09Kub5vAQEoP
	 ioz8mZqqq8zm6GVvrGrrAdAQRiigJzwcJdgjCnQRU4Ayw5YyFfDZgl68qS4leNlei+
	 zG3G7WVFRhB1o0hlbKMwYrfZ7F00Mt+4zO+fWXcs2fJ5W58190hldxzNXqTtavBkX8
	 FUFgGcGYskT3L8Uy5SCdUcbDMnr26uImJ1idozTbaSwv/2UgqIHDcpk72MoSt9wlZZ
	 86vMSO2kdReZ/MnWjLwsTauFzrQjEigFMxkh3OJn7OuBR9VQFlY/GmG/OFarz9LyoH
	 bomLVdHhDRTRA==
Date: Sun, 6 Dec 2026 06:53:13 +0200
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
Subject: Re: [RFC PATCH v10 27/28] docs: Include runfd kernel-doc in the
 userspace API manual
Message-ID: <axTqOcDc2MuGtrGa@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-28-jarkko@kernel.org>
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
In-Reply-To: <20261205032633.1702772-28-jarkko@kernel.org>

On Sat, Dec 05, 2026 at 05:26:32AM +0200, Jarkko Sakkinen wrote:
> Add a page that pulls in existing kernel-doc and link it from the
> userspace API index.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

Documentation has been extensively refined:

https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/plain/Documentation/userspace-api/runfd.rst?h=runfd

It contains a lot of datasheet type of tabular information and lists for
checking up things, and is actually a useful guide now to navigate all
of this.

The kdoc inclusions from other subsystems than runfd have been removed
as a result. Also associated kdocs have been rewritten in the style
and conventions of the respective subsystems.

The supplemental documentation I added fully supplements it (and more),
and kdoc-inclusions are only used for runfd API.

I made these changes because documentation was not in par with the
implementation anymore, and any interleaving between subsystem
changes should be wiped away as spotted.

The documentation contains detailed information of all phases of the
container life-cycle and various constraints affecting them.
There's also code examples.

Br, Jarkko
