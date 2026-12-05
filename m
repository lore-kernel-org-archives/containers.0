Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480018;
	b=rJjYGKsT1ly+OH8HF8SxtkZI0ft08zz7nUnko4sv/xMyxJ7sOJVMBnXckqHjOm8NQksL
	 UsdPX/8PylL2+9euVihoyM3vafBh+ZUTshJhV5+HQr8jYwkmxXwjmXvd1uvxk/34jwf4r
	 WDTabNsnxoMoPEfZDBMh0n4M/UPycybR1anKK65HNTd52/p7jvuE55PjbUulalbMH5zBR
	 YM6UvS8leCv7lEJqESWG9efwjaErmMcFunzxyy2ykSZgBH3CZxa86/KKrZMQlv8yP7Jam
	 UDuShVg98BkqmTH6te0duMTej/bDwWadNEV3qEDM87ojghjeko6A7XSUa6tVN4GwSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480018;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=toRAWOkOitopWTISWo3ZcSCRN87YgcJHV6OVaDxZ7P8=;
	b=3cIHQebIPhPUSP68+/kTNa/smvatE2tHF8PcErSAoLyFQL80CWDQI1pTfmVUT1y9eWJK
	 0/NtV3h1iXMksWIDQJbqhbJv+tc2nws7Byd+1r+wMC0i+dHhaL7FPQw7OaH5nvvFIcBIx
	 bVw0cEuNPW7pH2tB6TloZwPt9qwKyqlSB7lswcOjmy5tpGuWSkT9HxCmXkLyalVxT7moa
	 GgQNdfcopnag9UouZLoMgyEbrqrHodgzN2vLO88BEpyJR1+WuuyGk8m8H1O1N82SYkFBS
	 3Cd/MaEKXuimFvJktzhN4Uw9s0r7mNV6fEZJ6O3JIoVY2P9mB1v/AvbcpWmtv6lheag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UVB/wGJ1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 95767606A322;
	Sat,  5 Dec 2026 14:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVB/wGJ1
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A185E1F00936;
	Sat,  5 Dec 2026 14:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796480018;
	bh=toRAWOkOitopWTISWo3ZcSCRN87YgcJHV6OVaDxZ7P8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UVB/wGJ1IvxJfQqHMFjq831d0XlJfoOlOMqwJwcbW54OncIkRtuXwyJfh3GGAYodK
	 uWp+f0vnRbzjEussgqAVVtYIuX1D+sYytw+7TBcBPZa/BE2vJxsyn94y56O8E6sCqc
	 UaT00+j56q0NWWmfVzOemGTWv5qD5TX65hW/U4XDbyDgZ+YtDRGIfGfatNvNSn3gYI
	 mfwOQx+nvHSu/jozGDbnxOXeDn8sThKL7ZHiXO+5haGHpore/ieQlY+3+hCYjZRDlu
	 ohhTPAnqBD+jpiGQvjBkZEdyw5veFgsbNUXSrkBwEt/66qoNmJRjdGo+EKXlla5byT
	 ju0Lomn/ce6Ig==
Date: Sat, 5 Dec 2026 16:13:34 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: bot+bpf-ci@kernel.org
Cc: fsdevel@vger.kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	aleksa@amutable.com, alex@amutable.com, viro@zeniv.linux.org.uk,
	ast@kernel.org, akpm@linux-foundation.org, andrii@kernel.org,
	luto@amacapital.net, arnd@arndb.de, baolin.wang@linux.alibaba.com,
	bsegall@google.com, brauner@kernel.org, daniel@iogearbox.net,
	david@kernel.org, dhowells@redhat.com, dwmw2@infradead.org,
	dave@stgolabs.net, dietmar.eggemann@arm.com, eddyz87@gmail.com,
	emil@etsalapatis.com, ebiggers@kernel.org,
	georgia.garcia@canonical.com, giuseppe@scrivano.org,
	gnoack@google.com, hughd@google.com, ihor.solodrai@linux.dev,
	mingo@redhat.com, jmorris@namei.org, jack@suse.cz, jgg@nvidia.com,
	jlayton@kernel.org, jolsa@kernel.org, john.johansen@canonical.com,
	corbet@lwn.net, josef@toxicpand, a.com@smtp.subspace.kernel.org,
	juri.lelli@redhat.com, kees@kernel.org, kprateek.nayak@amd.com,
	kpsingh@kernel.org, memxor@gmail.com, lennart@poettering.net,
	liam@infradead.org, manfred@colorfullife.com, martin.lau@linux.dev,
	matt@bobrowski.net, mgorman@suse.de, mhocko@suse.com,
	mic@digikod.net, rppt@kernel.org, neal@gompa.dev, oleg@redhat.com,
	paul@paul-moore.com, ptikhomirov@virtuozzo.com,
	peterz@infradead.org, rdunlap@infradead.org, serge@hallyn.com,
	sergeh@kernel.org, skhan@linuxfoundation.org, song@kernel.org,
	stephen.smalley.work@gmail.com, rostedt@goodmis.org,
	vschneid@redhat.com, vincent.guittot@linaro.org,
	yonghong.song@linux.dev, zygmunt.krynicki@canonical.com,
	martin.lau@kernel.org, mason@kernel.org
Subject: Re: [RFC PATCH v10 01/28] userns: Factor out idmap validation and
 commit helpers
Message-ID: <axQcDjIibe6iP9Uu@kernel.org>
References: <20261205032633.1702772-2-jarkko@kernel.org>
 <365dd57788b38361b492e0624f72521096a60f3bdd5c55e7d375649d6bac7160@mail.kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <365dd57788b38361b492e0624f72521096a60f3bdd5c55e7d375649d6bac7160@mail.kernel.org>

On Sat, Dec 05, 2026 at 04:01:58AM +0000, bot+bpf-ci@kernel.org wrote:
> > userns: Factor out idmap validation and commit helpers
> 
> TL;DR: Commit message only: it claims "no functional change", but the
> extent-limit check and the map_write() error-path cleanup were rewritten. It
> asks the author to say so and explain why they are equivalent.

This, and other commit message issues reported by Sashiko have been
addressed at

	https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/log/?h=runfd

Other Sashiko and BPF bot issues have been addressed too, and fixup
diffs have been sent as responses to the corresponding patches.

Ucells is a Cells v3 ABI written in C:

	https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/ucells.git/about/?h=main

The gist:

- Ucells uses seccomp user notification to intercept Cells v3 syscalls
  and handle them in a userspace supervisor.
- The supervisor uses runfd to stage each cell’s namespaces,
  launch its init process, and track its exit.
- BPF programs enforce per-cell isolation rules at runfd and
  other kernel security hooks.

It's much more realistic than the Python daemon I had.

BPF LSM is still relatively fresh kernel feature that already exist in
the mainline, and  would really need more use cases so that we can make
it better.

I was wondering a while ago how I would practically use BPF LSM. Now it
found its use case :-) I'm glad it exists; otherwise this would not be
as conclusive as it is now.

Br, Jarkko
